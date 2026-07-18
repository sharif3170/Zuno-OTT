import 'package:zuno/models/video_model.dart';

class MoviesData {
  static List<VideoModel> getFeaturedMovies() {
    return [
      VideoModel(
        id: 'featured1',
        title: 'Inception',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O., but his tragic past may doom the project and his team to disaster.',
        duration: '2:28:00',
        viewCount: 2500000,
        publishDate: '2010-07-16',
        rating: 4.8,
      ),
    ];
  }

  static List<VideoModel> getActionMovies() {
    return [
      VideoModel(
        id: 'action1',
        title: 'The Dark Knight',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.',
        duration: '2:32:00',
        viewCount: 3000000,
        publishDate: '2008-07-18',
        rating: 4.9,
      ),
      VideoModel(
        id: 'action2',
        title: 'Avengers: Endgame',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_.jpg',
        channelTitle: 'Marvel Studios',
        description:
            'After the devastating events of Avengers: Infinity War, the universe is in ruins. With the help of remaining allies, the Avengers assemble once more in order to reverse Thanos\' actions and restore balance to the universe.',
        duration: '3:01:00',
        viewCount: 2800000,
        publishDate: '2019-04-26',
        rating: 4.7,
      ),
      VideoModel(
        id: 'action3',
        title: 'John Wick',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTU2NjA1ODgzMF5BMl5BanBnXkFtZTgwMTM2MTI4MjE@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Lionsgate',
        description:
            'An ex-hit-man comes out of retirement to track down the gangsters that killed his dog and took everything from him.',
        duration: '1:41:00',
        viewCount: 1800000,
        publishDate: '2014-10-24',
        rating: 4.5,
      ),
      VideoModel(
        id: 'action4',
        title: 'Mad Max: Fury Road',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZDRkODJhOTgtOTc1OC00NTgzLTk4NjItNDgxZDY4YjlmNDY2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'In a post-apocalyptic wasteland, a woman rebels against a tyrannical ruler in search for her homeland with the aid of a group of female prisoners, a psychotic worshiper, and a drifter named Max.',
        duration: '2:00:00',
        viewCount: 1900000,
        publishDate: '2015-05-15',
        rating: 4.6,
      ),
      VideoModel(
        id: 'action5',
        title: 'Mission: Impossible - Fallout',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZmUwZTg2YmMtMmZjOS00ZDYwLWI2ZDgtZDcyY2ZmMWMwZDdlXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'Ethan Hunt and his IMF team, along with some familiar allies, race against time after a mission gone wrong.',
        duration: '2:27:00',
        viewCount: 1700000,
        publishDate: '2018-07-27',
        rating: 4.4,
      ),
      VideoModel(
        id: 'action6',
        title: 'Terminator 2: Judgment Day',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNGMyMGNkMDUtMjc2Ni00NWFlLTgyODEtZTY2MzBiZTg0OWZiXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'TriStar Pictures',
        description:
            'A cyborg, identical to the one who failed to kill Sarah Connor, must now protect her teenage son, John Connor, from a more advanced and powerful cyborg.',
        duration: '2:17:00',
        viewCount: 2100000,
        publishDate: '1991-07-03',
        rating: 4.8,
      ),
      VideoModel(
        id: 'action7',
        title: 'The Matrix',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BN2NmN2VhMTQtMDNiOS00NDlhLTliMjgtODE2ZTY0ODQyNDRhXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers.',
        duration: '2:16:00',
        viewCount: 2400000,
        publishDate: '1999-03-31',
        rating: 4.7,
      ),
      VideoModel(
        id: 'action8',
        title: 'Gladiator',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYWQ4YmNjYjEtOWE1Zi00Y2U4LWI4NTAtMTU0MjkxNWQ1ZmJiXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family and sent him into slavery.',
        duration: '2:35:00',
        viewCount: 2000000,
        publishDate: '2000-05-05',
        rating: 4.6,
      ),
      VideoModel(
        id: 'action9',
        title: 'Die Hard',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMGNlYmM1NmQtYWExMS00NmRjLTg5ZmEtMmYyYzJkMzljYWMxXkEyXkFqcGc@._V1_.jpg',
        channelTitle: '20th Century Fox',
        description:
            'An NYPD officer tries to save his wife and several others taken hostage by German terrorists during a Christmas party at the Nakatomi Plaza in Los Angeles.',
        duration: '2:12:00',
        viewCount: 1900000,
        publishDate: '1988-07-20',
        rating: 4.5,
      ),
      VideoModel(
        id: 'action10',
        title: 'Heat',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTkxYjU1OTMtYWViZC00ZjAzLWI3MDktZGQ2N2VmMjVjNDRlXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'A group of professional bank robbers start to feel the heat from police when they unknowingly leave a clue at their latest heist.',
        duration: '2:50:00',
        viewCount: 1600000,
        publishDate: '1995-12-15',
        rating: 4.3,
      ),
    ];
  }

  static List<VideoModel> getComedyMovies() {
    return [
      VideoModel(
        id: 'comedy1',
        title: 'The Grand Budapest Hotel',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMzM5NjUxOTEyMl5BMl5BanBnXkFtZTgwNjEyMDM0MDE@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Fox Searchlight',
        description:
            'A writer encounters the owner of an aging high-class hotel, who tells him of his early years serving as a lobby boy in the hotel\'s glorious years under an exceptional concierge.',
        duration: '1:39:00',
        viewCount: 1200000,
        publishDate: '2014-03-28',
        rating: 4.2,
      ),
      VideoModel(
        id: 'comedy2',
        title: 'Superbad',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNjk0MzdlZGEtNTRkOC00ZDRiLWJkYjAtMzUzYTRiNzk1YTViXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'Two co-dependent high school seniors are forced to deal with separation anxiety after their plan to stage a booze-soaked party goes awry.',
        duration: '1:53:00',
        viewCount: 1500000,
        publishDate: '2007-08-17',
        rating: 4.0,
      ),
      VideoModel(
        id: 'comedy3',
        title: 'Bridesmaids',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjAyOTMyMzUxNl5BMl5BanBnXkFtZTcwODI4MzE0NA@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Universal Pictures',
        description:
            'Competition between the maid of honor and a bridesmaid, over who is the bride\'s best friend, threatens to upend the life of an out-of-work pastry chef.',
        duration: '2:05:00',
        viewCount: 1300000,
        publishDate: '2011-05-13',
        rating: 3.9,
      ),
      VideoModel(
        id: 'comedy4',
        title: 'The Hangover',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNDI2MzBhNzgtOWYyOS00NDM2LWE0OGYtOGQ0M2FjMTI2NTllXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'Three buddies wake up from a bachelor party in Las Vegas, with no memory of the previous night and the bachelor missing. They make their way around the city in order to find their friend before his wedding.',
        duration: '1:40:00',
        viewCount: 2000000,
        publishDate: '2009-06-05',
        rating: 4.1,
      ),
      VideoModel(
        id: 'comedy5',
        title: 'Anchorman',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTQ2MzYwMzk5Ml5BMl5BanBnXkFtZTcwOTI4NzUyMw@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'Ron Burgundy is the top-rated anchorman in San Diego, California 1974. But that\'s all about to change for Ron, and literally everyone else, when a woman becomes a new co-anchor.',
        duration: '1:34:00',
        viewCount: 1100000,
        publishDate: '2004-07-09',
        rating: 3.8,
      ),
      VideoModel(
        id: 'comedy6',
        title: 'Knives Out',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZDU5ZTRkYmItZjg0Mi00ZTQwLThjMWItNWM3MTMxMzVjZmVjXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Lionsgate',
        description:
            'A detective investigates the death of the patriarch of an eccentric, combative family.',
        duration: '2:10:00',
        viewCount: 1400000,
        publishDate: '2019-11-27',
        rating: 4.3,
      ),
      VideoModel(
        id: 'comedy7',
        title: 'The Nice Guys',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BM2YwNWZlZGEtYTEyZi00NjdjLWEwM2ItM2Q2MDMwZjkzMjk0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'In 1970s Los Angeles, a mismatched pair of private eyes investigate a missing girl and the mysterious death of a porn star.',
        duration: '1:56:00',
        viewCount: 900000,
        publishDate: '2016-05-20',
        rating: 3.7,
      ),
      VideoModel(
        id: 'comedy8',
        title: 'Hunt for the Wilderpeople',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjI1MDQ2MDg5Ml5BMl5BanBnXkFtZTgwMjc2NjM5ODE@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'The Orchard',
        description:
            'A national manhunt is ordered for a rebellious kid and his foster uncle who go missing in the wild New Zealand bush.',
        duration: '1:48:00',
        viewCount: 800000,
        publishDate: '2016-04-03',
        rating: 3.6,
      ),
      VideoModel(
        id: 'comedy9',
        title: 'What We Do in the Shadows',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BY2QxMTFhMzQtZWEzMS00MzI3LWE4NzUtYzAxNzgwNjcwNGQxXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'The Orchard',
        description:
            'Viago, Deacon and Vladislav are three flatmates who are also vampires, and they\'re finding that modern life makes it challenging to survive as a blood-sucking immortal.',
        duration: '1:26:00',
        viewCount: 700000,
        publishDate: '2014-06-19',
        rating: 3.5,
      ),
      VideoModel(
        id: 'comedy10',
        title: 'Shaun of the Dead',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BODVkZDA0NjMtOTkzZS00NDk3LWJlNmUtN2YxODAwYjc1ZTc3XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Universal Pictures',
        description:
            'A man decides to turn his life around during a zombie apocalypse.',
        duration: '1:39:00',
        viewCount: 1000000,
        publishDate: '2004-04-09',
        rating: 3.4,
      ),
    ];
  }

  static List<VideoModel> getDramaMovies() {
    return [
      VideoModel(
        id: 'drama1',
        title: 'The Shawshank Redemption',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMDAyY2FhYjctNDc5OS00MDNlLThiMGUtY2UxYWVkNGY2ZjljXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.',
        duration: '2:22:00',
        viewCount: 3500000,
        publishDate: '1994-09-23',
        rating: 4.9,
      ),
      VideoModel(
        id: 'drama2',
        title: 'Forrest Gump',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNDYwNzVjMTItZmU5YS00YjQ5LTljYjgtMjY2NDVmYWMyNWFmXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'The presidencies of Kennedy and Johnson, the events of Vietnam, Watergate, and other historical events unfold through the perspective of an Alabama man with an IQ of 75.',
        duration: '2:22:00',
        viewCount: 3200000,
        publishDate: '1994-07-06',
        rating: 4.8,
      ),
      VideoModel(
        id: 'drama3',
        title: 'The Pursuit of Happyness',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTQ5NjQ0NDI3NF5BMl5BanBnXkFtZTcwNDI0MjEzMw@@._V1_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'A struggling salesman takes custody of his son as he\'s poised to begin a life-changing professional career.',
        duration: '1:57:00',
        viewCount: 2100000,
        publishDate: '2006-12-15',
        rating: 4.7,
      ),
      VideoModel(
        id: 'drama4',
        title: 'Good Will Hunting',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNDdjZGQ5YzEtNTc2My00Mjc0LWFlMTctYzkwMzZlNzdiZWYzXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Miramax',
        description:
            'Will Hunting, a janitor at M.I.T., has a gift for mathematics, but needs help from a psychologist to find direction in his life.',
        duration: '2:06:00',
        viewCount: 1900000,
        publishDate: '1997-12-05',
        rating: 4.6,
      ),
      VideoModel(
        id: 'drama5',
        title: 'Dead Poets Society',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMDYwNGVlY2ItMWYxMS00YjZiLWE5MTAtYWM5NWQ2ZWJjY2Q3XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Touchstone Pictures',
        description:
            'Maverick teacher John Keating uses poetry to embolden his introverted students to live life on their own terms, but his methods come under fire when a student commits suicide.',
        duration: '2:08:00',
        viewCount: 1800000,
        publishDate: '1989-06-09',
        rating: 4.5,
      ),
      VideoModel(
        id: 'drama6',
        title: 'The Green Mile',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTUxMzQyNjA5MF5BMl5BanBnXkFtZTYwOTU2NTY3._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'The lives of guards on Death Row are affected by one of their charges: a black man accused of child murder and rape, yet who has a mysterious gift.',
        duration: '3:09:00',
        viewCount: 2000000,
        publishDate: '1999-12-10',
        rating: 4.4,
      ),
      VideoModel(
        id: 'drama7',
        title: 'American Beauty',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMDI1MDE0OTMtMmI2MS00Yjc2LTg2MTItMWExYTg5NzA1OGUzXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'A sexually frustrated suburban father has a mid-life crisis after becoming infatuated with his daughter\'s best friend.',
        duration: '2:02:00',
        viewCount: 1700000,
        publishDate: '1999-09-15',
        rating: 4.3,
      ),
      VideoModel(
        id: 'drama8',
        title: 'A Beautiful Mind',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BODNhMDFkOWItNzMxYi00N2U5LWIwY2QtNmUyZDEwYjliN2ViXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Universal Pictures',
        description:
            'After John Nash, a brilliant but asocial mathematician, accepts secret work in cryptography, his life takes a turn for the nightmarish.',
        duration: '2:15:00',
        viewCount: 1600000,
        publishDate: '2001-12-21',
        rating: 4.2,
      ),
      VideoModel(
        id: 'drama9',
        title: 'The Prestige',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTM3MzQ5MjQ5OF5BMl5BanBnXkFtZTcwMTQ3NzMzMw@@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'After a tragic accident, two stage magicians engage in a battle to create the ultimate illusion while sacrificing everything they hold dear, including life itself.',
        duration: '2:10:00',
        viewCount: 1800000,
        publishDate: '2006-10-20',
        rating: 4.1,
      ),
      VideoModel(
        id: 'drama10',
        title: '12 Years a Slave',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjExMTEzODkyN15BMl5BanBnXkFtZTcwNTU4NTc4OQ@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Fox Searchlight',
        description:
            'In the antebellum United States, Solomon Northup, a free black man from upstate New York, is abducted and sold into slavery.',
        duration: '2:14:00',
        viewCount: 1500000,
        publishDate: '2013-10-18',
        rating: 4.0,
      ),
    ];
  }

  static List<VideoModel> getHorrorMovies() {
    return [
      VideoModel(
        id: 'horror1',
        title: 'The Conjuring',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTM3NjA1NDMyMV5BMl5BanBnXkFtZTcwMDQzNDMzOQ@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'Paranormal investigators Ed and Lorraine Warren work to help a family terrorized by a dark presence in their farmhouse.',
        duration: '1:52:00',
        viewCount: 2200000,
        publishDate: '2013-07-19',
        rating: 4.3,
      ),
      VideoModel(
        id: 'horror2',
        title: 'Get Out',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BOGMzMjFiMDUtZWQ5Ny00MTUyLWEyYzItMzcwNzJjNzBmMjI4XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Universal Pictures',
        description:
            'A young African-American visits his white girlfriend\'s parents for the weekend, where his simmering uneasiness about their reception of him eventually reaches a boiling point.',
        duration: '1:44:00',
        viewCount: 2400000,
        publishDate: '2017-02-24',
        rating: 4.4,
      ),
      VideoModel(
        id: 'horror3',
        title: 'Hereditary',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNTEyZGQwODctYWJjZi00NjFmLTg3YmEtMzlhNjljOGZhMWMyXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'A24',
        description:
            'A grieving family is haunted by tragic and disturbing occurrences after the death of their secretive grandmother.',
        duration: '2:07:00',
        viewCount: 1600000,
        publishDate: '2018-06-08',
        rating: 4.1,
      ),
      VideoModel(
        id: 'horror4',
        title: 'A Quiet Place',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjI0MDMzNTQ0M15BMl5BanBnXkFtZTgwMTM5NzM3NDM@._V1_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'In a post-apocalyptic world, a family is forced to live in silence while hiding from monsters with ultra-sensitive hearing.',
        duration: '1:30:00',
        viewCount: 2000000,
        publishDate: '2018-04-06',
        rating: 4.2,
      ),
      VideoModel(
        id: 'horror5',
        title: 'The Exorcist',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZTQ4YTYwZTEtODA0Ni00MjQ3LTgxYmUtNWE1NzRkNGQ3NWE3XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'When a 12-year-old girl is possessed by a mysterious entity, her mother seeks the help of two priests to save her.',
        duration: '2:21:00',
        viewCount: 2300000,
        publishDate: '1973-12-26',
        rating: 4.5,
      ),
      VideoModel(
        id: 'horror6',
        title: 'The Babadook',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTk0NzMzODc2NF5BMl5BanBnXkFtZTgwOTYzNTM1MzE@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'IFC Films',
        description:
            'A mother and son are haunted by a dark presence that takes the form of a book.',
        duration: '1:34:00',
        viewCount: 900000,
        publishDate: '2014-05-22',
        rating: 3.8,
      ),
      VideoModel(
        id: 'horror7',
        title: 'Sinister',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjI5MTg1Njg0Ml5BMl5BanBnXkFtZTcwNzg2Mjc4Nw@@._V1_.jpg',
        channelTitle: 'Focus Features',
        description:
            'True-crime writer Ellison Oswalt finds a box of home movies in his attic that put his family in danger.',
        duration: '1:50:00',
        viewCount: 1100000,
        publishDate: '2012-10-12',
        rating: 3.9,
      ),
      VideoModel(
        id: 'horror8',
        title: 'It Follows',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNGZiYWRiYjAtODU0NS00YzAzLTk2MzQtZGVlMzVjM2M3MGQ3XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'A24',
        description:
            'A young woman is followed by an unknown supernatural force after a sexual encounter.',
        duration: '1:40:00',
        viewCount: 1000000,
        publishDate: '2014-08-27',
        rating: 3.7,
      ),
      VideoModel(
        id: 'horror9',
        title: 'The Witch',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTUyNzkwMzAxOF5BMl5BanBnXkFtZTgwMzc1OTk1NjE@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'A24',
        description:
            'A family in 1630s New England is torn apart by the forces of witchcraft, black magic and possession.',
        duration: '1:32:00',
        viewCount: 800000,
        publishDate: '2015-02-19',
        rating: 3.6,
      ),
      VideoModel(
        id: 'horror10',
        title: 'Scream',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BN2NkYTYzOGUtMzk1Yy00YmI0LWIzODEtMjQ0MWU0NWI4ODdlXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Dimension Films',
        description:
            'A year after the murder of her mother, a teenage girl is terrorized by a new killer, who targets the girl and her friends by using horror films as part of a deadly game.',
        duration: '1:51:00',
        viewCount: 1500000,
        publishDate: '1996-12-20',
        rating: 4.0,
      ),
    ];
  }

  static List<VideoModel> getRomanceMovies() {
    return [
      VideoModel(
        id: 'romance1',
        title: 'The Notebook',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZjE0ZjgzMzYtMTAxYi00NGMzLThmZDktNzFlMzA2MWRmYWQ0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'New Line Cinema',
        description:
            'A poor yet passionate young man falls in love with a rich young woman, giving her a sense of freedom, but they are soon separated because of their social differences.',
        duration: '2:03:00',
        viewCount: 1800000,
        publishDate: '2004-06-25',
        rating: 4.1,
      ),
      VideoModel(
        id: 'romance2',
        title: 'La La Land',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMGIyMjhiOWItYzA2Yi00YWU5LWJhMGQtZThlMjBjODYxZGI0XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Summit Entertainment',
        description:
            'While navigating their careers in Los Angeles, a pianist and an actress fall in love while attempting to reconcile their aspirations for the future.',
        duration: '2:08:00',
        viewCount: 1900000,
        publishDate: '2016-12-25',
        rating: 4.2,
      ),
      VideoModel(
        id: 'romance3',
        title: 'Titanic',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYzYyN2FiZmUtYWYzMy00MzViLWJkZTMtOGY1ZjgzNWMwN2YxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'A seventeen-year-old aristocrat falls in love with a kind but poor artist aboard the luxurious, ill-fated R.M.S. Titanic.',
        duration: '3:14:00',
        viewCount: 4000000,
        publishDate: '1997-12-19',
        rating: 4.5,
      ),
      VideoModel(
        id: 'romance4',
        title: 'Pride and Prejudice',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYzNkMjRmZGMtODg1Ni00MjIxLWI4MTYtOGEwM2YyMmZiMjUzXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Universal Pictures',
        description:
            'Sparks fly when spirited Elizabeth Bennet meets single, rich, and proud Mr. Darcy. But Mr. Darcy reluctantly finds himself falling in love with a woman beneath his class. Can each overcome their pride and prejudice?',
        duration: '2:09:00',
        viewCount: 1500000,
        publishDate: '2005-11-11',
        rating: 4.0,
      ),
      VideoModel(
        id: 'romance5',
        title: 'About Time',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTA1ODUzMDA3NzFeQTJeQWpwZ15BbWU3MDgxMTYxNTk@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'StudioCanal',
        description:
            'At the age of 21, Tim discovers he can travel in time and change what happens and has happened in his own life. His decision to make his world a better place by getting a girlfriend turns out not to be as easy as you might think.',
        duration: '2:03:00',
        viewCount: 1400000,
        publishDate: '2013-09-04',
        rating: 3.9,
      ),
      VideoModel(
        id: 'romance6',
        title: 'The Holiday',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZmEwNDg0M2QtMDdiNy00YTliLTk4ZjctOThjZjczODVmMTdkXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'Two women troubled with guy-problems swap homes in each other\'s countries, where they each meet a charming stranger.',
        duration: '2:03:00',
        viewCount: 1200000,
        publishDate: '2006-12-10',
        rating: 3.8,
      ),
      VideoModel(
        id: 'romance7',
        title: 'Before Sunrise',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZDZhZmI1ZTUtYWI3NC00NTMwLTk3NWMtNDc0OGNjM2I0ZjlmXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'A young man and woman meet on a train in Europe, and wind up spending one evening together in Vienna. Unfortunately, both know that this will probably be their only night together.',
        duration: '1:41:00',
        viewCount: 800000,
        publishDate: '1995-01-27',
        rating: 3.7,
      ),
      VideoModel(
        id: 'romance8',
        title: 'Eternal Sunshine of the Spotless Mind',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTY4NzcwODg3Nl5BMl5BanBnXkFtZTcwNTEwOTMyMw@@._V1_.jpg',
        channelTitle: 'Focus Features',
        description:
            'When their relationship turns sour, a couple undergoes a medical procedure to have each other erased from their memories.',
        duration: '1:48:00',
        viewCount: 1300000,
        publishDate: '2004-03-19',
        rating: 4.3,
      ),
      VideoModel(
        id: 'romance9',
        title: 'Crazy Rich Asians',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTYxNDMyOTAxN15BMl5BanBnXkFtZTgwMDg1ODYzNTM@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'This contemporary romantic comedy, based on a global bestseller, follows native New Yorker Rachel Chu to Singapore to meet her boyfriend\'s family.',
        duration: '2:00:00',
        viewCount: 1100000,
        publishDate: '2018-08-15',
        rating: 3.6,
      ),
      VideoModel(
        id: 'romance10',
        title: 'When Harry Met Sally',
        thumbnailUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIWJv7UayjMKTc-FWOofrMnZMbUtVSIV3wCQ&s',
        channelTitle: 'Columbia Pictures',
        description:
            'Harry and Sally have known each other for years, and are very good friends, but they fear sex would ruin the friendship.',
        duration: '1:35:00',
        viewCount: 1000000,
        publishDate: '1989-07-21',
        rating: 3.5,
      ),
    ];
  }

  // New categories
  static List<VideoModel> getSciFiMovies() {
    return [
      VideoModel(
        id: 'scifi1',
        title: 'Blade Runner 2049',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNzA1Njg4NzYxOV5BMl5BanBnXkFtZTgwODk5NjU3MzI@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'Young Blade Runner K\'s discovery of a long-buried secret leads him to track down former Blade Runner Rick Deckard, who\'s been missing for thirty years.',
        duration: '2:44:00',
        viewCount: 1600000,
        publishDate: '2017-10-06',
        rating: 4.6,
      ),
      VideoModel(
        id: 'scifi2',
        title: 'Interstellar',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYzdjMDAxZGItMjI2My00ODA1LTlkNzItOWFjMDU5ZDJlYWY3XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
        duration: '2:49:00',
        viewCount: 2200000,
        publishDate: '2014-11-07',
        rating: 4.7,
      ),
      VideoModel(
        id: 'scifi3',
        title: 'Arrival',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTExMzU0ODcxNDheQTJeQWpwZ15BbWU4MDE1OTI4MzAy._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'A linguist works with the military to communicate with alien lifeforms after twelve mysterious spacecraft appear around the world.',
        duration: '1:56:00',
        viewCount: 1300000,
        publishDate: '2016-11-11',
        rating: 4.4,
      ),
      VideoModel(
        id: 'scifi4',
        title: 'Ex Machina',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYTg1MWI0YzYtOGRhMS00YWIzLWIzNmQtODIxZDE4Yzc2YmMxXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'A24',
        description:
            'A young programmer is selected to participate in a breakthrough experiment in synthetic intelligence by evaluating the human qualities of a highly advanced humanoid A.I.',
        duration: '1:48:00',
        viewCount: 1100000,
        publishDate: '2014-01-21',
        rating: 4.3,
      ),
      VideoModel(
        id: 'scifi5',
        title: 'District 9',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTM4OTI1OTM5NF5BMl5BanBnXkFtZTcwMzk5MTU1Mg@@._V1_.jpg',
        channelTitle: 'TriStar Pictures',
        description:
            'Violence ensues after an extraterrestrial race forced to live in slum-like conditions on Earth finds a kindred spirit in a government agent exposed to their biotechnology.',
        duration: '1:52:00',
        viewCount: 1400000,
        publishDate: '2009-08-14',
        rating: 4.2,
      ),
      VideoModel(
        id: 'scifi6',
        title: 'The Matrix Reloaded',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZDQ5Yzc3MGMtZTBmMC00MGU3LTgwODYtYzM4MDQxYWVhNTcyXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'Freedom fighters Neo, Trinity and Morpheus continue to lead the revolt against the Machine Army, unleashing their arsenal of extraordinary skills and weaponry against the systematic forces of repression and exploitation.',
        duration: '2:18:00',
        viewCount: 1800000,
        publishDate: '2003-05-15',
        rating: 4.1,
      ),
      VideoModel(
        id: 'scifi7',
        title: 'Minority Report',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTc4ZGRkZTMtNTBkZi00Y2VkLWE4MjEtNjUxNDZjMDRhZDk3XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: '20th Century Fox',
        description:
            'In a future where a special police unit is able to arrest murderers before they commit their crimes, an officer from that unit is himself accused of a future murder.',
        duration: '2:25:00',
        viewCount: 1500000,
        publishDate: '2002-06-21',
        rating: 4.0,
      ),
      VideoModel(
        id: 'scifi8',
        title: 'The Fifth Element',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BODU4ZTE5MWYtNmY2MC00NDkyLTk0NDgtNTk5YjgzMzc4NmQwXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'In the colorful future, a cab driver unwittingly becomes the central figure in the search for a legendary cosmic weapon to keep Evil and Mr. Zorg at bay.',
        duration: '2:06:00',
        viewCount: 1300000,
        publishDate: '1997-05-09',
        rating: 3.9,
      ),
      VideoModel(
        id: 'scifi9',
        title: 'Ghost in the Shell',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNzBkNjdjZTctNjdhOS00NmIyLTlkNjQtY2EwNGMwYmZjNTIxXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'A hacker known as the Puppet Master is hunted by a female cyborg cop and her partner. This film also reveals the origins of her transformation and the emergence of her superior super-consciousness.',
        duration: '1:58:00',
        viewCount: 900000,
        publishDate: '1995-11-18',
        rating: 3.8,
      ),
      VideoModel(
        id: 'scifi10',
        title: 'Gattaca',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYjM3NzI0OWMtMzg1ZC00ZGUxLWIyYmYtZjk0NWU2Yjk2ZjMxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Columbia Pictures',
        description:
            'A genetically inferior man assumes the identity of a superior one in order to pursue his lifelong dream of space travel.',
        duration: '1:59:00',
        viewCount: 800000,
        publishDate: '1997-10-24',
        rating: 3.7,
      ),
    ];
  }

  static List<VideoModel> getThrillerMovies() {
    return [
      VideoModel(
        id: 'thriller1',
        title: 'Gone Girl',
        thumbnailUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_VOcG3sPQVdvNi-jF69klUxn5Q_5LQxDIFA&s',
        channelTitle: '20th Century Fox',
        description:
            'With his wife\'s disappearance having become the focus of an intense media circus, a man sees the spotlight turned on him when it\'s suspected that he may not be innocent.',
        duration: '2:29:00',
        viewCount: 1800000,
        publishDate: '2014-10-03',
        rating: 4.3,
      ),
      VideoModel(
        id: 'thriller2',
        title: 'The Girl with the Dragon Tattoo',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTc2Mjc0MDg3MV5BMl5BanBnXkFtZTcwMjUzMDkxMw@@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Sony Pictures',
        description:
            'Journalist Mikael Blomkvist is aided in his search for a woman who has been missing for forty years by Lisbeth Salander, a young computer hacker.',
        duration: '2:38:00',
        viewCount: 1500000,
        publishDate: '2011-12-20',
        rating: 4.2,
      ),
      VideoModel(
        id: 'thriller3',
        title: 'Shutter Island',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BOTJkNmQ1NDAtMDIxNC00YzdmLWFiZjQtYjM3MDM4OGJmZTcwXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'In 1954, a U.S. marshal investigates the disappearance of a murderer who escaped from a hospital for the criminally insane.',
        duration: '2:18:00',
        viewCount: 1700000,
        publishDate: '2010-02-19',
        rating: 4.1,
      ),
      VideoModel(
        id: 'thriller4',
        title: 'The Prestige',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTM3MzQ5MjQ5OF5BMl5BanBnXkFtZTcwMTQ3NzMzMw@@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'After a tragic accident, two stage magicians engage in a battle to create the ultimate illusion while sacrificing everything they hold dear, including life itself.',
        duration: '2:10:00',
        viewCount: 1900000,
        publishDate: '2006-10-20',
        rating: 4.4,
      ),
      VideoModel(
        id: 'thriller5',
        title: 'Memento',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BYmQ3MjliNjAtNWFiZS00YWI1LTlmZTktMzBiNDE1NjRhZjU0XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'Summit Entertainment',
        description:
            'A man with short-term memory loss attempts to track down the murderer of his wife.',
        duration: '1:53:00',
        viewCount: 1200000,
        publishDate: '2000-10-11',
        rating: 4.5,
      ),
      VideoModel(
        id: 'thriller6',
        title: 'The Departed',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNzJlOWYxZWQtMTQ5MC00NmU0LWFhMWQtZjk0OGI1OTIzZjU0XkEyXkFqcGc@._V1_QL75_UY281_CR4,0,190,281_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'An undercover cop and a mole in the police attempt to identify each other while infiltrating an Irish gang in South Boston.',
        duration: '2:31:00',
        viewCount: 1600000,
        publishDate: '2006-10-06',
        rating: 4.6,
      ),
      VideoModel(
        id: 'thriller7',
        title: 'Zodiac',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNDFkMTRkZmQtM2I0NC00NjJjLWJlMDctNTNiZWYxYzhjZDZiXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'A San Francisco cartoonist becomes an amateur detective obsessed with tracking down the Zodiac killer.',
        duration: '2:37:00',
        viewCount: 1100000,
        publishDate: '2007-03-02',
        rating: 4.0,
      ),
      VideoModel(
        id: 'thriller8',
        title: 'Prisoners',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTg0NTIzMjQ1NV5BMl5BanBnXkFtZTcwNDc3MzM5OQ@@._V1_.jpg',
        channelTitle: 'Warner Bros',
        description:
            'When Keller Dover\'s daughter and her friend go missing, he takes matters into his own hands as the police pursue multiple leads and the pressure mounts.',
        duration: '2:33:00',
        viewCount: 1300000,
        publishDate: '2013-09-20',
        rating: 4.1,
      ),
      VideoModel(
        id: 'thriller9',
        title: 'The Girl on the Train',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZTg4MGViYTMtYTFkMC00YzVlLWExZDItOTM4NTUwMjc2NTE2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'A divorcee becomes entangled in a missing persons investigation that promises to send shocks throughout her life.',
        duration: '1:52:00',
        viewCount: 1000000,
        publishDate: '2016-10-07',
        rating: 3.9,
      ),
      VideoModel(
        id: 'thriller10',
        title: 'No Country for Old Men',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjA5Njk3MjM4OV5BMl5BanBnXkFtZTcwMTc5MTE1MQ@@._V1_.jpg',
        channelTitle: 'Paramount Pictures',
        description:
            'Violence and mayhem ensue after a hunter stumbles upon a drug deal gone wrong and more than two million dollars in cash near the Rio Grande.',
        duration: '2:02:00',
        viewCount: 1400000,
        publishDate: '2007-11-21',
        rating: 4.3,
      ),
    ];
  }

  // New Kids category
  static List<VideoModel> getKidsMovies() {
    return [
      VideoModel(
        id: 'cartoon1',
        title: 'The Lion King',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjIwMjE1Nzc4NV5BMl5BanBnXkFtZTgwNDg4OTA1NzM@._V1_.jpg',
        channelTitle: 'Disney',
        description:
            'A young lion prince is cast out of his pride by his cruel uncle, who claims he killed his father. While the uncle rules with an iron paw, the prince grows up beyond the Savannah, living by a philosophy: No worries for the rest of your days.',
        duration: '1:58:00',
        viewCount: 3000000,
        publishDate: '1994-06-15',
        rating: 4.5,
      ),
      VideoModel(
        id: 'cartoon2',
        title: 'Toy Story',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BZTA3OWVjOWItNjE1NS00NzZiLWE1MjgtZDZhMWI1ZTlkNzYwXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Pixar',
        description:
            'A cowboy doll is profoundly threatened and jealous when a new spaceman figure supplants him as top toy in a boy\'s room.',
        duration: '1:21:00',
        viewCount: 2800000,
        publishDate: '1995-11-22',
        rating: 4.6,
      ),
      VideoModel(
        id: 'cartoon3',
        title: 'Finding Nemo',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNWViMTMzY2QtZDY4NC00NGU2LWJmNzktYmExMmNjMmFkYWUzXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Pixar',
        description:
            'After his son is captured in the Great Barrier Reef and taken to Sydney, a timid clownfish sets out on a journey to bring him home.',
        duration: '1:40:00',
        viewCount: 2600000,
        publishDate: '2003-05-30',
        rating: 4.4,
      ),
      VideoModel(
        id: 'cartoon4',
        title: 'Spirited Away',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTQ2MzMxMzI5MF5BMl5BanBnXkFtZTcwNDEzMTUyMQ@@._V1_.jpg',
        channelTitle: 'Studio Ghibli',
        description:
            'During her family\'s move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits, and where humans are changed into beasts.',
        duration: '2:05:00',
        viewCount: 2400000,
        publishDate: '2001-07-20',
        rating: 4.7,
      ),
      VideoModel(
        id: 'cartoon5',
        title: 'The Incredibles',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTY5OTU0OTc2NV5BMl5BanBnXkFtZTcwMzU4MDcyMQ@@._V1_.jpg',
        channelTitle: 'Pixar',
        description:
            'A family of undercover superheroes, while trying to live the quiet suburban life, are forced into action to save the world.',
        duration: '1:55:00',
        viewCount: 2200000,
        publishDate: '2004-11-05',
        rating: 4.3,
      ),
      VideoModel(
        id: 'cartoon6',
        title: 'Shrek',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMTk2NTE1NTE0M15BMl5BanBnXkFtZTgwNjY4NTYxMTE@._V1_.jpg',
        channelTitle: 'DreamWorks',
        description:
            'A mean lord exiles fairytale creatures to the swamp of a grumpy ogre, who must go on a quest and rescue a princess for the lord in order to get his land back.',
        duration: '1:30:00',
        viewCount: 2000000,
        publishDate: '2001-05-18',
        rating: 4.2,
      ),
      VideoModel(
        id: 'cartoon7',
        title: 'Frozen',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BNzI3OTZjM2UtYzQ4My00NzhlLWE4MGMtNjMzNjQxNjNlZGJjXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Disney',
        description:
            'When the newly crowned Queen Elsa accidentally uses her power to turn things into ice to curse her home in infinite winter, her sister Anna teams up with a mountain man, his playful reindeer, and a snowman to change the weather condition.',
        duration: '1:42:00',
        viewCount: 2900000,
        publishDate: '2013-11-27',
        rating: 4.4,
      ),
      VideoModel(
        id: 'cartoon8',
        title: 'Moana',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMjI4MzU5NTExNF5BMl5BanBnXkFtZTgwNzY1MTEwMDI@._V1_.jpg',
        channelTitle: 'Disney',
        description:
            'In Ancient Polynesia, when a terrible curse incurred by the Demigod Maui reaches Moana\'s island, she answers the Ocean\'s call to seek out the Demigod to set things right.',
        duration: '1:47:00',
        viewCount: 1800000,
        publishDate: '2016-11-23',
        rating: 4.3,
      ),
      VideoModel(
        id: 'cartoon9',
        title: 'Coco',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMDIyM2E2NTAtMzlhNy00ZGUxLWI1NjgtZDY5MzhiMDc5NGU3XkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Pixar',
        description:
            'Aspiring musician Miguel, confronted with his family\'s ancestral ban on music, enters the Land of the Dead to find his great-great-grandfather, a legendary singer.',
        duration: '1:45:00',
        viewCount: 1900000,
        publishDate: '2017-10-27',
        rating: 4.5,
      ),
      VideoModel(
        id: 'cartoon10',
        title: 'Zootopia',
        thumbnailUrl:
            'https://m.media-amazon.com/images/M/MV5BMGNjNDRhOTctZjU2OS00ODBkLWFkZWEtMjI4ZWQ4MTllMTFiXkEyXkFqcGc@._V1_.jpg',
        channelTitle: 'Disney',
        description:
            'In a city of anthropomorphic animals, a rookie bunny cop and a cynical con artist fox must work together to uncover a conspiracy.',
        duration: '1:48:00',
        viewCount: 1700000,
        publishDate: '2016-03-04',
        rating: 4.4,
      ),
    ];
  }

  static List<VideoModel> getAllMovies() {
    List<VideoModel> allMovies = [];
    allMovies.addAll(getFeaturedMovies());
    allMovies.addAll(getActionMovies());
    allMovies.addAll(getComedyMovies());
    allMovies.addAll(getDramaMovies());
    allMovies.addAll(getHorrorMovies());
    allMovies.addAll(getRomanceMovies());
    allMovies.addAll(getSciFiMovies());
    allMovies.addAll(getThrillerMovies());
    allMovies.addAll(getKidsMovies()); // Add kids movies
    return allMovies;
  }
}
