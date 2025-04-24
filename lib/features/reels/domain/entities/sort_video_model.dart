class SortVideo {
  int page;
  int perPage;
  List<Video> videos;
  int totalResults;
  String nextPage;
  String url;

  SortVideo({
    required this.page,
    required this.perPage,
    required this.videos,
    required this.totalResults,
    required this.nextPage,
    required this.url,
  });

  factory SortVideo.fromJson(Map<String, dynamic> json) => new SortVideo(
    page: json["page"],
    perPage: json["per_page"],
    videos: new List<Video>.from(json["videos"].map((x) => Video.fromJson(x))),
    totalResults: json["total_results"],
    nextPage: json["next_page"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "per_page": perPage,
    "videos": new List<dynamic>.from(videos.map((x) => x.toJson())),
    "total_results": totalResults,
    "next_page": nextPage,
    "url": url,
  };
}

class Video {
  int id;
  int width;
  int height;
  int duration;
  dynamic fullRes;
  List<dynamic> tags;
  String url;
  String image;
  dynamic avgColor;
  User user;
  List<VideoFile> videoFiles;
  List<VideoPicture> videoPictures;

  Video({
    required this.id,
    required this.width,
    required this.height,
    required this.duration,
    required this.fullRes,
    required this.tags,
    required this.url,
    required this.image,
    required this.avgColor,
    required this.user,
    required this.videoFiles,
    required this.videoPictures,
  });

  factory Video.fromJson(Map<String, dynamic> json) => Video(
    id: json["id"],
    width: json["width"],
    height: json["height"],
    duration: json["duration"],
    fullRes: json["full_res"],
    tags: json["tags"] != null ? List<dynamic>.from(json["tags"]) : [],
    url: json["url"],
    image: json["image"],
    avgColor: json["avg_color"],
    user: User.fromJson(json["user"]),
    videoFiles: json["video_files"] != null
        ? List<VideoFile>.from(json["video_files"].map((x) => VideoFile.fromJson(x)))
        : [],
    videoPictures: json["video_pictures"] != null
        ? List<VideoPicture>.from(json["video_pictures"].map((x) => VideoPicture.fromJson(x)))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "width": width,
    "height": height,
    "duration": duration,
    "full_res": fullRes,
    "tags": new List<dynamic>.from(tags.map((x) => x)),
    "url": url,
    "image": image,
    "avg_color": avgColor,
    "user": user.toJson(),
    "video_files": new List<dynamic>.from(videoFiles.map((x) => x.toJson())),
    "video_pictures": new List<dynamic>.from(videoPictures.map((x) => x.toJson())),
  };
}

class User {
  int id;
  String name;
  String url;

  User({
    required this.id,
    required this.name,
    required this.url,
  });

  factory User.fromJson(Map<String, dynamic> json) => new User(
    id: json["id"],
    name: json["name"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "url": url,
  };
}

class VideoFile {
  int id;
  String quality;
  String fileType;
  int width;
  int height;
  double fps;
  String link;
  int size;

  VideoFile({
    required this.id,
    required this.quality,
    required this.fileType,
    required this.width,
    required this.height,
    required this.fps,
    required this.link,
    required this.size,
  });

  factory VideoFile.fromJson(Map<String, dynamic> json) => VideoFile(
    id: json["id"],
    quality: json["quality"] ?? '',
    fileType: json["file_type"] ?? '',
    width: json["width"] ?? 0,
    height: json["height"] ?? 0,
    fps: json["fps"] ?? 0.0,
    link: json["link"] ?? '',
    size: json["size"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "quality": quality,
    "file_type": fileType,
    "width": width,
    "height": height,
    "fps": fps,
    "link": link,
    "size": size,
  };
}

class VideoPicture {
  int id;
  int nr;
  String picture;

  VideoPicture({
    required this.id,
    required this.nr,
    required this.picture,
  });

  factory VideoPicture.fromJson(Map<String, dynamic> json) => new VideoPicture(
    id: json["id"],
    nr: json["nr"] ?? '',
    picture: json["picture"]?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nr": nr,
    "picture": picture,
  };
}
