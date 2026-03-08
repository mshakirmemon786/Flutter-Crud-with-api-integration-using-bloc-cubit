import 'package:flutter_crud_with_api_integration_using_bloc_cubit/core/services/local_storage_service.dart';
import 'package:flutter_crud_with_api_integration_using_bloc_cubit/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_cubit.dart';
import 'home_state.dart';
import '../user/model/user_model.dart';
import '../user/repository/user_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  List<UserModel> filteredUsers = [];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterUsers(List<UserModel> allUsers, String query) {
    setState(() {
      filteredUsers = allUsers.where((user) {
        final q = query.toLowerCase();
        return user.firstName.toLowerCase().contains(q) ||
            user.lastName.toLowerCase().contains(q) ||
            user.username.toLowerCase().contains(q) ||
            user.gender.toLowerCase().contains(q) ||
            user.country.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(UserRepository())..fetchUsers(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("All Users", style: TextStyle(color: Colors.white)),
          backgroundColor: const Color(0xFF6A11CB),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                await LocalStorageService().clearToken();
                Navigator.pushReplacementNamed(context, AppRoutes.splash);
              },
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onChanged: (query) {
                      if (state is HomeLoaded) {
                        _filterUsers(state.users, query);
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ),

        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is HomeError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeLoaded) {
              final usersToShow = searchController.text.isEmpty
                  ? state.users
                  : filteredUsers;

              if (usersToShow.isEmpty) {
                return const Center(child: Text("No users found"));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: usersToShow.length,
                itemBuilder: (context, index) {
                  final user = usersToShow[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      title: Text("${user.firstName} ${user.lastName}"),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Username: ${user.username}"),
                          Text("Gender: ${user.gender}"),
                          Text("Country: ${user.country}"),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showEditDialog(context, user),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              context.read<HomeCubit>().deleteUser(user.id);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

void _showEditDialog(BuildContext context, UserModel user) {
  final firstNameController = TextEditingController(text: user.firstName);
  final lastNameController = TextEditingController(text: user.lastName);
  final usernameController = TextEditingController(text: user.username);
  final genderController = TextEditingController(text: user.gender);
  final countryController = TextEditingController(text: user.country);
  final passwordController = TextEditingController(text: user.password);

  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text("Edit User"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: firstNameController,
                decoration: const InputDecoration(labelText: "First Name"),
              ),
              TextField(
                controller: lastNameController,
                decoration: const InputDecoration(labelText: "Last Name"),
              ),
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(labelText: "Username"),
              ),
              TextField(
                controller: genderController,
                decoration: const InputDecoration(labelText: "Gender"),
              ),
              TextField(
                controller: countryController,
                decoration: const InputDecoration(labelText: "Country"),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: "Password (Optional)",
                ),
                obscureText: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final updatedUser = UserModel(
                id: user.id,
                firstName: firstNameController.text,
                lastName: lastNameController.text,
                username: usernameController.text,
                gender: genderController.text,
                country: countryController.text,
                password: passwordController.text,
              );

              context.read<HomeCubit>().editUser(
                updatedUser,
                passwordController.text.isEmpty
                    ? null
                    : passwordController.text,
              );

              Navigator.pop(dialogContext);
            },
            child: const Text("Save"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("Cancel"),
          ),
        ],
      );
    },
  );
}
