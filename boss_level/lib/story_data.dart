class StoryChoice {
  const StoryChoice({
    required this.text,
    required this.nextNodeId,
    this.affectionDelta = 0,
    this.courageDelta = 0,
  });

  final String text;
  final int nextNodeId;
  final int affectionDelta;
  final int courageDelta;
}

class StoryNode {
  const StoryNode({
    required this.id,
    required this.title,
    required this.story,
    required this.dialogue,
    required this.mood,
    required this.backgroundAsset,
    required this.choices,
  });

  final int id;
  final String title;
  final String story;
  final String dialogue;
  final String mood;
  final String backgroundAsset;
  final List<StoryChoice> choices;
}

class EndingResult {
  const EndingResult({
    required this.title,
    required this.story,
    required this.backgroundAsset,
  });

  final String title;
  final String story;
  final String backgroundAsset;
}

const int endingCheckNodeId = -1;
const int lostNodeId = -2;

const EndingResult lostEnding = EndingResult(
  title: 'Ending 4 - Dừng giữa đường',
  story:
      'Nhóm tan rã trước khi demo. Mỗi người quay lại việc riêng và dự án chỉ còn trong ghi chú.',
  backgroundAsset: 'assets/backgrounds/lost.svg',
);

const Map<int, StoryNode> storyNodes = {
  0: StoryNode(
    id: 0,
    title: 'Node 0 - Khởi động',
    story: 'Bạn và Linh được ghép chung nhóm cho bài tập app đa nền tảng.',
    dialogue: '"Mình lo UI, bạn thử lo logic được không?"',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/summer_intro.svg',
    choices: [
      StoryChoice(
        text: 'Ok, mình lập task board ngay',
        affectionDelta: 1,
        courageDelta: 1,
        nextNodeId: 1,
      ),
      StoryChoice(text: 'Làm gì cũng được, tùy bạn', affectionDelta: 1, nextNodeId: 1),
    ],
  ),
  1: StoryNode(
    id: 1,
    title: 'Node 1 - Chia việc',
    story: 'Nhóm cần chốt công việc vì hạn nộp còn 5 ngày.',
    dialogue: '"Cần rõ ràng: màn hình nào, API nào, ai test?"',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/summer_intro.svg',
    choices: [
      StoryChoice(
        text: 'Lập checklist rõ ràng',
        courageDelta: 1,
        nextNodeId: 3,
      ),
      StoryChoice(
        text: 'Để tối mai tính tiếp',
        courageDelta: 1,
        nextNodeId: 10,
      ),
    ],
  ),
  3: StoryNode(
    id: 3,
    title: 'Node 3 - Bắt đầu chạy',
    story: 'Bạn tạo project và bắt đầu ghép các màn hình.',
    dialogue: '"Build chạy rồi, giờ cần xử lý bug layout."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/chat_evening.svg',
    choices: [
      StoryChoice(text: 'Cập nhật tiến độ liên tục', affectionDelta: 1, nextNodeId: 7),
      StoryChoice(text: 'Làm xong rồi mới báo', nextNodeId: 8),
    ],
  ),
  7: StoryNode(
    id: 7,
    title: 'Node 7 - Nhóm vận hành tốt',
    story: 'Mọi thứ bắt đầu vào nếp, task được đóng đều.',
    dialogue:
        '"Nhóm mình đang vào guồng, cứ giữ nhịp này là ổn."',
    mood: 'dere',
    backgroundAsset: 'assets/backgrounds/close_moment.svg',
    choices: [
      StoryChoice(
        text: 'Chốt thêm buổi test chung',
        affectionDelta: 2,
        courageDelta: 1,
        nextNodeId: 9,
      ),
      StoryChoice(text: 'Kệ, để tự chạy', nextNodeId: 8),
    ],
  ),
  8: StoryNode(
    id: 8,
    title: 'Node 8 - Lệch nhịp',
    story:
        'Nhóm vẫn làm, nhưng bắt đầu rời rạc và không rõ ai đang gặp vấn đề gì.',
    dialogue: '"Có bug thì cứ tạo issue, đừng để sát deadline mới sửa."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/chat_evening.svg',
    choices: [
      StoryChoice(text: 'Họp gấp 30 phút để đồng bộ', courageDelta: 1, nextNodeId: 10),
      StoryChoice(text: 'Kệ nó, ai xong gì thì nộp', nextNodeId: 13),
    ],
  ),
  9: StoryNode(
    id: 9,
    title: 'Node 9 - Tăng tốc',
    story: 'Nhóm đẩy nhanh tiến độ, tinh thần hợp tác tốt hơn.',
    dialogue:
        '"Nếu chốt xong logic tối nay, mai mình test được hết."',
    mood: 'dere',
    backgroundAsset: 'assets/backgrounds/close_moment.svg',
    choices: [
      StoryChoice(text: 'Chốt ngay buổi fix lỗi', courageDelta: 1, nextNodeId: 10),
    ],
  ),
  10: StoryNode(
    id: 10,
    title: 'Node 10 - Gặp mặt team',
    story: 'Cả nhóm ngồi lại ở thư viện để chốt màn hình cuối.',
    dialogue:
        '"Phần giao diện ổn rồi, cần đảm bảo điều hướng không lỗi nữa."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/date_night.svg',
    choices: [
      StoryChoice(
        text: 'Thêm kiểm thử thủ công',
        affectionDelta: 2,
        nextNodeId: 12,
      ),
      StoryChoice(
        text: 'Thêm test case nhanh',
        courageDelta: 1,
        nextNodeId: 12,
      ),
    ],
  ),
  12: StoryNode(
    id: 12,
    title: 'Node 12 - Demo thử',
    story:
        'Buổi demo thử đầu tiên chạy được, nhưng vẫn còn lỗi nhỏ.',
    dialogue: '"Còn 1-2 bug nhỏ, fix kịp là bài này rất ổn."',
    mood: 'dere',
    backgroundAsset: 'assets/backgrounds/close_moment.svg',
    choices: [
      StoryChoice(text: 'Fix ngay trong đêm', affectionDelta: 2, nextNodeId: 14),
      StoryChoice(text: 'Để mai tính', nextNodeId: 13),
    ],
  ),
  13: StoryNode(
    id: 13,
    title: 'Node 13 - Chạm deadline',
    story: 'Nhóm vẫn chạy được app, nhưng thiếu độ ổn định.',
    dialogue: '"Nếu không xử lý tiếp thì dễ rớt điểm phần demo."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/chat_evening.svg',
    choices: [
      StoryChoice(text: 'Vẫn nộp bản hiện tại', nextNodeId: endingCheckNodeId),
      StoryChoice(text: 'Tạm dừng dự án', nextNodeId: lostNodeId),
    ],
  ),
  14: StoryNode(
    id: 14,
    title: 'Node 14 - Nước rút',
    story:
        'Còn 1 đêm trước hạn nộp, cả nhóm phải quyết định cách đóng gói bản cuối.',
    dialogue: '"Chốt phương án ngay bây giờ, tránh sửa lại phút cuối."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/farewell_station.svg',
    choices: [
      StoryChoice(text: 'Làm thêm để bản nộp thật chi tiết', courageDelta: 2, nextNodeId: 15),
      StoryChoice(text: 'Nộp cơ bản cho kịp hạn', nextNodeId: 16),
    ],
  ),
  15: StoryNode(
    id: 15,
    title: 'Node 15 - Bản nộp hoàn chỉnh',
    story:
        'Nhóm đã fix lỗi quan trọng, giao diện rõ ràng và demo mượt.',
    dialogue:
        '"OK, version này đủ tự tin để lên nộp rồi!"',
    mood: 'dere',
    backgroundAsset: 'assets/backgrounds/farewell_station.svg',
    choices: [
      StoryChoice(
        text: 'Bấm submit',
        affectionDelta: 1,
        nextNodeId: endingCheckNodeId,
      ),
    ],
  ),
  16: StoryNode(
    id: 16,
    title: 'Node 16 - Bản nộp an toàn',
    story: 'Nhóm chọn nộp bản cơ bản, dù chạy ổn nhưng ít điểm nhấn.',
    dialogue: '"Vẫn qua môn, nhưng tiếc vì chưa đẩy hết sức."',
    mood: 'tsun',
    backgroundAsset: 'assets/backgrounds/farewell_station.svg',
    choices: [
      StoryChoice(text: 'Kết thúc dự án', nextNodeId: endingCheckNodeId),
    ],
  ),
};

EndingResult resolveEnding({required int affection, required int courage}) {
  if (affection >= 5 && courage >= 4) {
    return const EndingResult(
      title: 'Ending 1 - Demo xuất sắc',
      story:
          'Nhóm nộp bản ổn định, giao diện đẹp, demo trọn vẹn. Thầy đánh giá cao khả năng phối hợp và quy trình làm việc.',
      backgroundAsset: 'assets/backgrounds/happy.svg',
    );
  }

  if (affection >= 5 && courage < 4) {
    return const EndingResult(
      title: 'Ending 2 - Khá tốt nhưng còn tiếc',
      story:
          'Nhóm nộp đủ tính năng chính nhưng thiếu độ chau chuốt. Kết quả ổn, nhưng vẫn có thể tốt hơn nếu quyết liệt hơn.',
      backgroundAsset: 'assets/backgrounds/regret.svg',
    );
  }

  return const EndingResult(
    title: 'Ending 3 - Qua môn ổn định',
    story:
        'Dự án đạt mức cơ bản và qua môn. Nhóm rút ra bài học về chia việc và quản lý thời gian cho môn đa nền tảng.',
    backgroundAsset: 'assets/backgrounds/friend.svg',
  );
}
