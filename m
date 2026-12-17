Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C86A606A33B
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iWFyjozz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UOgITQ8W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dOhS/ASo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:From:Message-ID:Date:MIME-Version:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=fPlmEdE+YO3Gyi+GOxbdKiYkyUcdGHVzCsMOuem280M=; b=iWFyjozzbvxB78cyU+ls6JQ+c8
	8lAKtWrJUGbKDI1W+iGRiAsjlrZh6cBJS2i4OjWWXTXNR+Y3zY1xN5uXgSd5nbcHc1naEfKiY+wjy
	u18Tg4H965ESmT4emPb49hyE66nm1oETWhpz+PyFUq6/AqmxOzKlN7ZBzdwpR032VbJI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeAgF-000000007Js-3aHb;
	Thu, 17 Dec 2026 12:33:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3q9YjawkbAEg289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com>)
 id 1xeAgE-000000007Jf-2DoX
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 12:33:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:From:Subject:Message-ID:Date:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8aRrxr3GVXeUNVHNj568c0UOk/u7v9GOba57VOLiXsk=; b=UOgITQ8Wphk6boY9LPnby8poFa
 UjTQ/QKepYqrIIiVYP6AFaKd633xiKgfuZcSoJ17G57pezOniBlbr8Ew9s6pmfTF9ZIqFVSxvgVBy
 RtbXNIE9D1QWWBE/flHLGJBkS7zvY/SQNQs5rNbBlfoHCo3C/jcYf8TUj0raGSA8Y3bY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:From:Subject:Message-ID:Date:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8aRrxr3GVXeUNVHNj568c0UOk/u7v9GOba57VOLiXsk=; b=dOhS/ASobq9Gg5wHXR4KuKvGUm
 JRliDJymkM1CPSNS2PJXQs0fKBL6LtzrFSox5iWrGi0ScDNtn2dxKfbyu1eVyfHm6SWTkoK9HUBfr
 vKm2z76M0UDrMMWl/h3rtvEh10Uwmq/Mb3rpF2Sd/aVktpFFj8LKg3ZvklZTO70MGRJA=;
Received: from mail-oi1-f198.google.com ([209.85.167.198])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeAgD-000000000FP-0bAZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 12:33:54 +0000
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-5735cd94235so647492b6e.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 04:33:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510827; x=1798115627;
 h=content-type:to:from:subject:message-id:date:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8aRrxr3GVXeUNVHNj568c0UOk/u7v9GOba57VOLiXsk=;
 b=usz0+uOAIWYEU+khtSoCDyBGTEKRSHM0KALuuaosXO3W35EFG5G273ILGygyexF8aC
 dZj0vKbvFPvMCkfM6Rhn3QZ58jo0jtJ4WORbpmLeKV467IGhHDA1Q6rv+Ht4azjp3mGF
 ijQWJ2n0NNAbMiA5h2CId5DlC/wJGazbw0jja0Ezmicyg8l9lgg9rPUF2uoyhCJodmdy
 EAiML9XFqqs7oK6sf9Z/4xQFcCM8MyC5bR9aw2IKTe/h3ftKxygFdAQQGP3rUM5sIozr
 JDO/si+AGeREKf1uMrQF0ahZdRhY2DktkJR3z59fXC2N+DxuRD9pXF+a6lk5d3Wlg3rU
 AwAw==
X-Forwarded-Encrypted: i=1;
 AL+hErHCwMj/StXvyQz1Ps2rupdXblZbl8NnxHa23YGruH0tO2FI7G2HD+4CAybU0K8yrn7K8E1Bm681dZovnSdm6GFv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGGTOiMwrAYy+a1DfBaFZGMSMM98rRQKnhJ3i9y6L/1UphHj8j2
 h8M1IONrJyY1QsmgnPpZWO3Z/a3aeudi6ylwrS72MeVwQak05TQcvT6a+JCICFuD7EUrWKmhEOm
 zIHNqyXRALfUoAqguU++SZPjrBXNchh8XZ0JJd6LU9v9x5ncesT9gqt83chA=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5183:b0:4dc:1374:99ae with SMTP id
 5614622812f47-582739e64e7mr1004296b6e.56.1797510827557; Thu, 17 Dec 2026
 04:33:47 -0800 (PST)
Date: Thu, 17 Dec 2026 04:33:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23d6ab.85da8077.280ac3.0008.GAE@google.com>
From: syzbot <syzbot+listf72dc34412c9f590509d@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 syzkaller-bugs@googlegroups.com
X-Spam-Score: 0.3 (/)
X-Headers-End: 1xeAgD-000000000FP-0bAZ
Subject: [f2fs-dev] [syzbot] Monthly f2fs report (Dec 2026)
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello f2fs maintainers/developers,

This is a 31-day syzbot report for the f2fs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/f2fs

During the period, 0 new issues were detected and 0 were fixed.
In total, 8 issues are still open and 85 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 1372    Yes   INFO: task hung in f2fs_balance_fs
                  https://syzkaller.appspot.com/bug?extid=8b85865808c8908a0d8c
<2> 6       Yes   kernel BUG in clear_inode (5)
                  https://syzkaller.appspot.com/bug?extid=fc026e87558558f75c00
<3> 2       Yes   INFO: task hung in f2fs_llseek
                  https://syzkaller.appspot.com/bug?extid=942fb6ce3ac2843a1420

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
