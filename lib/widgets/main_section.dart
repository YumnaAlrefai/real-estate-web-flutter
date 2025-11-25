import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/data.dart';
import 'package:real_estate_app/responsive.dart';
import 'package:real_estate_app/widgets/home_banner.dart';

class MainSection extends StatelessWidget {
  const MainSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          HomeBanner(),
          IconInfo(),
          Divider(),
          Projects(),
          Recommendations(),
        ],
      ),
    );
  }
}

class IconInfo extends StatelessWidget {
  const IconInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding * 3.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildIconInfo(context, Icons.supervisor_account, '67+', 'Clients'),
          buildIconInfo(context, Icons.location_on, '139+', 'Projects'),
          buildIconInfo(context, Icons.public, '30+', 'Countries'),
          buildIconInfo(context, Icons.star, '13k+', 'Stars'),
        ],
      ),
    );
  }

  Column buildIconInfo(
    BuildContext context,
    IconData icon,
    String text,
    String label,
  ) {
    return Column(
      children: [
        Icon(icon, size: Responsive.isDesktop(context) ? 50 : 30),
        SizedBox(height: kDefaultPadding / 2),
        Text(
          text,
          style: Responsive.isMobile(context)
              ? Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: kPrimaryColor,
                  fontSize: 20,
                )
              : Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: kPrimaryColor,
                  fontSize: 30,
                ),
        ),
        Text(label, style: Theme.of(context).textTheme.titleSmall!),
      ],
    );
  }
}

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ' Our projects',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: Colors.white),
          ),
          SizedBox(height: kDefaultPadding),
          Responsive(
            desktop: buildProjects(
              crossAxisCount: 3,
              childAspectRatio: 0.65,
              itemCount: demoProjects.length,
              itemBuilder: (context, index) => ProjectCard(index: index),
            ),
            tablet: buildProjects(
              crossAxisCount: 3,
              childAspectRatio: size >= 1000
                  ? 0.68
                  : (size >= 950
                        ? 0.65
                        : (size >= 840 ? 0.55 : (size >= 750 ? 0.48 : 0.44))),
              itemCount: demoProjects.length,
              itemBuilder: (context, index) => ProjectCard(index: index),
            ),
            largeMobile: buildProjects(
              crossAxisCount: 2,
              childAspectRatio: size >= 650
                  ? 0.63
                  : (size >= 600 ? 0.6 : (size >= 550 ? 0.5 : 0.4)),
              itemCount: demoProjects.length,
              itemBuilder: (context, index) => ProjectCard(index: index),
            ),
            mobile: buildProjects(
              crossAxisCount: 1,
              childAspectRatio: size >= 350
                  ? 0.7
                  : (size >= 310
                        ? 0.6
                        : (size >= 250
                              ? 0.5
                              : (size >= 200
                                    ? 0.4
                                    : (size >= 100 ? 0.3 : 0.1)))),
              itemCount: demoProjects.length,
              itemBuilder: (context, index) => ProjectCard(index: index),
            ),
          ),
        ],
      ),
    );
  }

  GridView buildProjects({
    required int itemCount,
    required int crossAxisCount,
    required double childAspectRatio,
    required IndexedWidgetBuilder itemBuilder,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: kDefaultPadding,
        crossAxisSpacing: kDefaultPadding,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
    );
  }
}

class ProjectCard extends StatelessWidget {
  final int index;
  const ProjectCard({required this.index, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(kDefaultPadding),
      color: kSecondaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(demoProjects[index].image!, fit: BoxFit.cover),
          SizedBox(height: kDefaultPadding),
          Flexible(
            child: Text(
              demoProjects[index].title!,
              style: Theme.of(context).textTheme.titleSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: kDefaultPadding),
          Text(demoProjects[index].description!, style: TextStyle(height: 1.5)),
          SizedBox(height: kDefaultPadding),
          TextButton(
            onPressed: () {},
            child: Text('More info >', style: TextStyle(color: kPrimaryColor)),
          ),
        ],
      ),
    );
  }
}

class Recommendations extends StatelessWidget {
  const Recommendations({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ' Client recommendations',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: Colors.white),
          ),
          SizedBox(height: kDefaultPadding),
          ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  demoRecommendations.length,
                  (index) => RecommendationCard(index: index),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RecommendationCard extends StatelessWidget {
  final int index;
  const RecommendationCard({required this.index, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: kDefaultPadding),
      child: Container(
        constraints: BoxConstraints(minHeight: 250),
        width: 400,
        padding: EdgeInsets.all(kDefaultPadding),
        color: kSecondaryColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(demoRecommendations[index].image!),
              ),
              title: Text(
                demoRecommendations[index].name!,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              subtitle: Text(demoRecommendations[index].source!),
            ),
            SizedBox(height: kDefaultPadding / 2),
            Text(
              demoRecommendations[index].text!,
              style: TextStyle(height: 1.5),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
