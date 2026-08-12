import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/router/app_routes.dart';
import 'package:weather_app/app/theming/app_colors.dart';
import 'package:weather_app/core/utils/extensions/num_extensions.dart';
import 'package:weather_app/core/utils/extensions/widget_extensions.dart';
import 'package:weather_app/features/search/data/models/weather_model.dart';
import 'package:weather_app/features/search/logic/search_cubit.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      height: .infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(end: .bottomCenter, begin: .topCenter, colors: [AppColors.lightNavyColor, AppColors.lightNavyColor, AppColors.whiteColor]),
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparentColor,
        appBar: AppBar(
          backgroundColor: AppColors.transparentColor,
          title: Text("Search Weather", style: TextStyle(fontWeight: .bold)),
        ),
        body: Padding(
          padding: .all(16),
          child: Column(
            children: [
              TextFormField(
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                controller: context.read<SearchCubit>().searchController,
                onChanged: (_) => context.read<SearchCubit>().searchForWeather(),
                decoration: InputDecoration(
                  hintText: "Search...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: .circular(16)),
                ),
              ),
              24.vGap,
              Expanded(
                child: BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    if (state is SearchInitial) {
                      return Text("Search for a city").center;
                    } else if (state is SearchLoading) {
                      return CircularProgressIndicator().center;
                    } else if (state is SearchSuccess) {
                      return ListView.separated(
                        itemCount: state.weathers.length,
                        itemBuilder: (_, int index) {
                          final WeatherModel weather = state.weathers[index];
                          return ListTile(
                            onTap: () => Navigator.of(context).pushNamed(AppRoutes.home.route, arguments: weather),
                            leading: Icon(Icons.location_on_outlined),
                            title: Text(weather.name),
                            subtitle: Text("${weather.region}, ${weather.country}"),
                          );
                        },
                        separatorBuilder: (_, _) {
                          return Divider(color: Colors.black.withAlpha(50));
                        },
                      );
                    } else {
                      return Text((state as SearchFailure).message).center;
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
