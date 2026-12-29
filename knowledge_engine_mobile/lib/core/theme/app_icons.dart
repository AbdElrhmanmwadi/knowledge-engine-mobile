import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

/// Every icon in the app, named for what it means here.
///
/// All come from one family (Iconsax): outlined by default, filled for the
/// selected section and inside coloured circles.
abstract final class AppIcons {
  // Sections
  static const chat = IconsaxPlusLinear.message_text;
  static const chatFilled = IconsaxPlusBold.message_text;
  static const documents = IconsaxPlusLinear.folder_2;
  static const documentsFilled = IconsaxPlusBold.folder_2;
  static const ask = IconsaxPlusLinear.search_status;
  static const askFilled = IconsaxPlusBold.search_status;
  static const voice = IconsaxPlusLinear.microphone_2;
  static const voiceFilled = IconsaxPlusBold.microphone_2;
  static const translate = IconsaxPlusLinear.language_square;
  static const translateFilled = IconsaxPlusBold.language_square;

  // Things
  static const file = IconsaxPlusBold.document_text;
  static const addFile = IconsaxPlusBold.document_upload;
  static const addFolder = IconsaxPlusBold.folder_add;
  static const audioFile = IconsaxPlusLinear.audio_square;
  static const sources = IconsaxPlusLinear.book_1;
  static const history = IconsaxPlusLinear.clock_1;
  static const email = IconsaxPlusLinear.sms;
  static const emailSent = IconsaxPlusLinear.sms_tracking;
  static const person = IconsaxPlusLinear.user;
  static const password = IconsaxPlusLinear.lock_1;
  static const code = IconsaxPlusLinear.key;
  static const technical = IconsaxPlusLinear.code;
  static const number = IconsaxPlusLinear.hashtag_1;

  // Actions
  static const add = IconsaxPlusLinear.add;
  static const newChat = IconsaxPlusLinear.message_add;
  static const attach = IconsaxPlusLinear.paperclip_2;
  static const search = IconsaxPlusLinear.search_normal_1;
  static const refresh = IconsaxPlusLinear.refresh_2;
  static const copy = IconsaxPlusLinear.copy;
  static const delete = IconsaxPlusLinear.trash;
  static const clear = IconsaxPlusLinear.eraser_1;
  static const download = IconsaxPlusLinear.receive_square;
  static const send = IconsaxPlusLinear.arrow_up;
  static const show = IconsaxPlusLinear.eye;
  static const hide = IconsaxPlusLinear.eye_slash;
  static const settings = IconsaxPlusLinear.setting_2;
  static const options = IconsaxPlusLinear.setting_4;
  static const more = IconsaxPlusLinear.more;
  static const signOut = IconsaxPlusLinear.logout_1;
  static const open = IconsaxPlusLinear.arrow_right_3;
  static const back = IconsaxPlusLinear.arrow_left;
  static const like = IconsaxPlusLinear.like_1;
  static const likeFilled = IconsaxPlusBold.like_1;
  static const dislike = IconsaxPlusLinear.dislike;
  static const dislikeFilled = IconsaxPlusBold.dislike;
  static const listen = IconsaxPlusLinear.volume_high;

  // The arrow Flutter's own expanding rows use.
  static const expand = Icons.expand_more;

  // Iconsax cuts a line through its filled media buttons.
  static const play = Icons.play_arrow_rounded;
  static const stop = Icons.stop_rounded;

  // States
  static const done = IconsaxPlusLinear.tick_circle;
  static const verified = IconsaxPlusLinear.verify;
  static const info = IconsaxPlusLinear.info_circle;
  static const warning = IconsaxPlusLinear.danger;
  static const error = IconsaxPlusLinear.close_circle;
  static const waiting = IconsaxPlusLinear.clock_1;
  static const notFound = IconsaxPlusBold.discover;
}
