import 'package:flutter/material.dart';
import 'package:yanivash/features/settings/presentation/invites_request/widgets/invite_teachers_widget.dart';
import 'package:yanivash/features/settings/presentation/invites_request/widgets/join_request/join_requiest_widget.dart';
import 'package:yanivash/features/settings/presentation/invites_request/widgets/sent_invitations/sent_invitation_widget.dart';

class InvitesRequest extends StatelessWidget {
  const InvitesRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          InviteTeachersWidget(),
          SentInvitationWidget(),
          JoinRequiestWidget(),
        ],
      ),
    );
  }
}
