Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECBE606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Sz5/EjhQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f+KktPLh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bsz/+znE;
	dkim=neutral header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=eTzeF03g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:Mime-Version:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V9ywzGFV8W5cyGM3OTt187zoT+Zyna++/oZ10JkLXJo=; b=Sz5/EjhQ2VejUvAOgwiAeutpH6
	9cHcwvdNGgDSKQB4j1XEae+XdKzKzg+biYLoYeiiOXF9xipZNWgNlu1jpzfBzLEu3b/qw84E7ITEE
	VZhnG+DLb8ePM+8aogfrqyvUPCiHNaEVY2poSY13pLV4eUbRmHMDCjA9hAkx/Qru2IXw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xebj7-0000000049h-1Tiv;
	Fri, 18 Dec 2026 17:26:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <huk23@m.fudan.edu.cn>) id 1xebj5-0000000049b-0em3
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 17:26:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Cc:Date:Message-Id:Subject:Mime-Version:
 Content-Transfer-Encoding:Content-Type:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tKyDOVBJwdvWbctGup5cN2vgle2OTzamtV/9S+MN8Bk=; b=f+KktPLhJ9ca/92HDGgaR2v9Eh
 aXv1ahYNS4cZeYQG/+0wh1dSecgmJ/MQLicE5YbCeHM9MqfS9pRKawNgyIduXFNsAc8SNuyrkdvMi
 GVuPVv9/Q6ttw0R8HX0LdRME+X5130KWoovZsAd+FrKVTJ3puR9LYByKn61qi6C4bPQQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Cc:Date:Message-Id:Subject:Mime-Version:Content-Transfer-Encoding:
 Content-Type:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tKyDOVBJwdvWbctGup5cN2vgle2OTzamtV/9S+MN8Bk=; b=Bsz/+znE2N1lEGQSoovQMLgOpd
 9mpbkzYVSBnUPtINt/MT4LJ5+52inb1J0FrOQzFGHqMPp1y2QX7bAjHIjsHp24rDnTZkqr56TqH1K
 OSlwM2ZXwlcLBTMEFCwX2Pj05JGWyFn3LinlrnKuXIeVvo4pbe2dR/El11fcQlS5ZLS0=;
Received: from bg1.exmail.qq.com ([114.132.77.159])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xebj2-000000004iA-32vO
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 17:26:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
 s=sorc2401; t=1797614765;
 bh=tKyDOVBJwdvWbctGup5cN2vgle2OTzamtV/9S+MN8Bk=;
 h=From:Mime-Version:Subject:Message-Id:Date:To;
 b=eTzeF03g3VJwwSw+QAlz1zyXQBh3LM0h6yA0bXXaEoOclFIaV5gV3SMR+/tGmw5Bg
 SMb3exg1ZIsJpAhatgJeGIIF41QWeMtI026VgoRfyDUK23WF80A5sMtLrgkUNri38/
 IJTG7F4ZBIiqLvYzvJCyfivZFfgk3Z1y/EV+nf+I=
X-QQ-mid: esmtpgz15t1797614761tb2150217
X-QQ-Originating-IP: qKKnSv6JtbK5RXSp5190JMl7ihkHmZteY7/lcQGenAk=
Received: from smtpclient.apple ( [202.120.234.212])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 01:25:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13898939369427844565
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Message-Id: <F06B2C06-0538-4362-B836-B7034AFA5BA5@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:25:48 +0800
To: Jaegeuk Kim <jaegeuk@kernel.org>,
 Chao Yu <chao@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: ObFHHlrAm440nQbUzormWtIsEdxxK5LJqRt5P6ZORH+8fvHS98Fjj4Ou
 oNr+nqZLcF7K5tHPu7LNWO/WPCALQ/tg1F0YCj9x3hbhfcm9um2BIJAm3qrD/8iOX6TYQOF
 rfyMxbT0aXhsY08E66+qqC17NKsSMMfBW4jpnmAHyVwiQ6L2PGypxfLuqVWPBw36VZGFoWc
 P30OKa/dgjU2F7lSkRzC+ITJhzj58B1UAlcUWr6uYGh+/sOK7nraVGq4r6m8FpB6DiiLxKk
 v/IhZ5eDZYGc+djZpPHA8gU4BaQi4aVAiY8zDBwORhgMQPrtHcYA0XYz02mdfQJf2TRdhc6
 G7RKT3qmsHj7uAY1Ng6zIurUYFNz2YJcGg8ZcpmxgXNG5nHdqK1D+V0UtEKfkLTvatzoHMq
 iwlXpTeT5C+6n0zQMYHL2JeXT4PerjwkUvWeYniU4mXbfuODCJ9175AJzSbdI1BC/ffasUe
 7lkdl9FXOiq7Bnvnriet43Ix9ovntIHie7CT9gxz98tgRrr7iMm8MYwdPECz/g1wGWksInv
 UBxR30hhlgrzfqJlCt0w9KMx4oRov7Gm3yDQ9p7ZEsvQ23gHcFgQCndEBRtJlYrW+xT5ahG
 jj5p0gf2sgTt0JSmskwus2yd0h9ZbIrs5wXH2NfozqlCnyzKusqgslR4X/i5SxeWxXDbbDf
 qOt9etnF+5l2T57jIebwAlpYAHvbaBKIorUXVhVSgK2DVWl/BGFBqDC001etmc2s6b1x3RT
 7KKSUpXvQsaVCkrddo8DIdTg3vAt7V5SDk9iAGzcG+VnUSLueaLqVzxbfpzBkZxWj8xIzH8
 03ZP6sAYjXpvuJ/Q4PJKMGK/HeKtOIlU9VSAIxd1sKsOxo8lkaUzrIPXUBp4KVn5Rf714h8
 K5yo0wkZk8TTHm35I9CBA/+bysBIAoaWN8teK4PPZj+KKMOL1W9L19+ZmbKGJaKSC7y3Oeq
 UNcccoOSvwg0KC3YNnILSpoZj/z8pzsnMyZo0qTOy/eS9jo1nouIi+NTZ35x7ykMNT/yDUu
 U/QgH+eWgnN9duks7/zrDLG9phOR5jiZmvzTr40g==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xebj2-000000004iA-32vO
Subject: [f2fs-dev] [BUG] f2fs: slab-out-of-bounds read in
 f2fs_get_node_info() during recovery
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?utf-8?B?6IOh54Sc?= via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jaegeuk and Chao,

Mounting a crafted f2fs image triggers a 1-byte slab-out-of-bounds read
in f2fs_get_node_info() during roll-forward recovery on next-20261217
(4ec6bc80cce1).

In the recovery path (f2fs_recover_fsync_data -> find_fsync_dnodes ->
f2fs_recover_inode_cache -> f2fs_get_node_info), current_nat_addr()
calls f2fs_test_bit(block_off, nm_i->nat_bitmap) at fs/f2fs/node.h:226
(fs/f2fs/f2fs.h:3536) and reads 1 byte right past the end of the
64-byte nat_bitmap allocated in init_node_manager(). It looks like the
nid coming from the recovery dnode is not validated against max_nid
before querying NAT.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261217.config
  https://raw.githubusercontent.com/pghk13/poc/main/f2fs-f2fs_get_node_info/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in f2fs_get_node_info (fs/f2fs/f2fs.h:3536 fs/f2fs/node.h:226 fs/f2fs/node.c:640)
Read of size 1 at addr ff1100000c822040 by task poc/247

CPU: 0 UID: 0 PID: 247 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load1_noabort (mm/kasan/report_generic.c:378)
f2fs_get_node_info (fs/f2fs/f2fs.h:3536 fs/f2fs/node.h:226 fs/f2fs/node.c:640)
f2fs_recover_inode_cache (fs/f2fs/node.c:2956)
find_fsync_dnodes.constprop.0 (fs/f2fs/recovery.c:467)
f2fs_recover_fsync_data (fs/f2fs/recovery.c:929)
f2fs_fill_super (fs/f2fs/super.c:5629)
get_tree_bdev_flags (fs/super.c:2111)
get_tree_bdev (fs/super.c:2134)
f2fs_get_tree (fs/f2fs/super.c:5810)
vfs_get_tree (fs/super.c:2171)
fc_mount (fs/namespace.c:1295)
do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
path_mount (fs/namespace.c:4508)
__x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 fs/namespace.c:4725 fs/namespace.c:4725)
</TASK>

Allocated by task 247:
 __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
 __kmalloc_node_track_caller_noprof (include/linux/kasan.h:268 mm/slub.c:5601 mm/slub.c:5732)
 kmemdup_noprof (mm/util.c:138)
 init_node_manager (include/linux/fortify-string.h:713 fs/f2fs/node.c:3424)
 f2fs_build_node_manager (fs/f2fs/node.c:3488)
 f2fs_fill_super (fs/f2fs/super.c:5523)
 get_tree_bdev_flags (fs/super.c:2111)
 get_tree_bdev (fs/super.c:2134)
 f2fs_get_tree (fs/f2fs/super.c:5810)
 vfs_get_tree (fs/super.c:2171)
 fc_mount (fs/namespace.c:1295)
 do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
 path_mount (fs/namespace.c:4508)
 __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 fs/namespace.c:4725 fs/namespace.c:4725)

The buggy address belongs to the object at ff1100000c822000
which belongs to the cache kmalloc-part-08-64 of size 64
The buggy address is located 0 bytes to the right of
allocated 64-byte region [ff1100000c822000, ff1100000c822040)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xc822

Memory state around the buggy address:
 ff1100000c821f00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ff1100000c821f80: fb fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
>ff1100000c822000: 00 00 00 00 00 00 00 00 fc fc fc fc fc fc fc fc
                                           ^
 ff1100000c822080: fa fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
 ff1100000c822100: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Note: this was found using automated testing with LLM assistance 
and manually verified on next-20261217.

Best regards,
Kun Hu

_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
