Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074CD606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SGOATmbk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OQj3lN+C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PHxTBX8V;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRY13/6k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=uwng0DJ4f/9O5tOq5+vt+Fw8ql/CNKdtuuW6LcE0VxM=; b=SGOATmbk6fWrJfOUQMeG85aYf5
	/s5vSrcZ/l/qz1+w1HOL2yWt4AXIGWnZz4efyns5o7Zn6gpNWmprVyEclZZGPuAdlXOABtUQmonDB
	q9VYK2r9Ar+Jg45hjymo6RKSVW92myqp3yhAdeLKNY0KLKApkc0K49GyIy+kHTSqSbFU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiqIK-000000005Ud-36B4;
	Wed, 30 Dec 2026 09:48:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zangyangyang66@gmail.com>) id 1xiqIH-000000005UA-49Vo
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:48:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oeBzmYou1/BoJHCQhmWlbjlzeh11H6uvRIH1VSHVkiw=; b=OQj3lN+CWdBIoDU69tpFEcnrnj
 u33VYhVrje+BTo3OtchgSL9E2N8L1/lFfyI97lCnnp/dz0wyPspim2gXfeUk4noxgJEw/6nD89FnG
 /ZzrRq/Gi/yJYjE1OLK5UdWgdmEB7YKXXOreVhaOkcSuizTYBUy5UyPKza/gxrtlIGsw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oeBzmYou1/BoJHCQhmWlbjlzeh11H6uvRIH1VSHVkiw=; b=PHxTBX8VGb+W6wis9oWWDagbIf
 lyQbewcDBiJuWj5rtX1vx6X6E/tRDYCyENau9YPK5nw4LpwNClU+x5RTjUZceta29dJcu2q7lrc+6
 xTm7S2nLpJlu+0Lp/iC1VTTm29QJRLrAyNuoRSJgFbC5y1UJs2dFpi/wGG7hUg+d3i84=;
Received: from mail-pl1-f182.google.com ([209.85.214.182])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiqIE-000000005KF-3XqI
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 09:48:28 +0000
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f738ca2c22so42169505ad.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 01:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798624101; x=1799228901; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oeBzmYou1/BoJHCQhmWlbjlzeh11H6uvRIH1VSHVkiw=;
 b=TRY13/6kR5qUNxDZy8hTSS1qgxHSr23MiTMUuJj3XfWtPxtx3yFCX0HWlMengf3u6l
 /ueiCIWy4zYJPF3PqZb/JvojVkHX7Ltl7ufGFsC4jYq3EeZwRJkpJ47Io+m8mPlnFGic
 k2NjpQn0CIAQNMruhB7C/tp4AzuDhZRsEsRE63n+CMFIAEYHzKgZsjGaikTPsgq9zMhL
 GcZkjpBl0RXQIROoPEJJdJCoXQyqznROirzXuBCOnfNqR3NpRSlCXfopZgWuCNgi57ah
 SxyyDLTObP3HwSNGkj7vlv3Cav/yoyr8LKh2meE6qvs46+oImpZkdgt5eESsjfA0nGYX
 NRWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798624101; x=1799228901;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oeBzmYou1/BoJHCQhmWlbjlzeh11H6uvRIH1VSHVkiw=;
 b=VisHvtN2Hry1hizSVJql3ktOG5nwrVm1BG1DFpp+TrDEliE/YRrJwUHeKCLqe8itIG
 IGWOlOegKCN/LKxXsI9crADp+KP/r/IVjNTm7kYzw8Pi4gh/cQKuK7giyUyqeKLKvqse
 K3uHiDR6Va0+H8OKolT8HGSzogz4CbxKvPu09gjXiqgr8hkx79sHaWbjSGvAKk+2GW2k
 BlCD3ASSPlw97HeiXytcTYE3pMrsma6DJ5nWqUfaFk/aS7QZQX0rFdvq6PWNs/PfuHxS
 5K20nuWZJGOK82jyQ0y3YQbR7PBFxPdyvLnhxz6QWvYUUKmWQHGAFtnpq4ZJSVOpMny5
 4LUw==
X-Gm-Message-State: AB4q+uHpXPmOCpKM/IdV6qEnV707aBBoddK0b+5eX1n/8JjegOiFP3XH
 vAzHP/2PH/GjElRuoNNQYvKFA5AsRKgoXWLaJ6q6Dt6k7EnufR0V+rwl
X-Gm-Gg: AZFdTZctUMpxyVT8J5NS+BZmp3T5V367Wd2S4GtXDpIbpN4O3WpxBCSjohC/s5+QBec
 tIzcO38SxBKhKYo/drjp2u0IFuy397fFiEtmwztt3hlpTBnDSq2CdKwu4YPtPqwMEM2R1gsNlnq
 DEZJG/QCP4VX0cPw9XdjqPlO5S+6nfZDo35JJ4B9ZV40FXZcFx0xPLtLR4MroNgF2BdjfZ6WgIH
 YSS6Xmug/3lzgLo10ct5f4YkQ+Pw9QDkbG2EJ2tibJq0Ol8TSwsTw/one0QruX5+pmsMSM8inKU
 qJGYcQr51IOPJzQgEme5dn6oaSaGdj5QlDmgJM3PG0gqWsMxEf56Sho/VeYeolkq8i7TwlyLCm4
 WASBB1XzGmTfgZqsjkpnTSflj3VMBC2R6KvRNC1KAMO7tQzQVM8uA1MJNzijsRUGANvFQP5VGgC
 1/eHERgyuvihJ1IdvDpC+hQctd4+o/hZJd8Jjcpbw4Fm7pEGPTCIRK6rlhUsYHTnzuIA9yz8fyo
 GAsd16mjjJPDMFK2FXKsfBua+luUrM/sS9wb1l0oWEiT1qNqqRmUAEXXeR41jC9JZLP8O1a3ATG
 qeuFj2z5qx5JuACI3qxc2MrOCZ8rOIRQLXhkElkd887WB2Rxq8TgoIpw8TjPvPjztAIcc3ucTIj
 dQ9ikZpDhsqf8Ysk=
X-Received: by 2002:a17:903:1c9:b0:2f7:294a:5ee with SMTP id
 d9443c01a7336-2f772372befmr232553135ad.58.1798624101083; 
 Wed, 30 Dec 2026 01:48:21 -0800 (PST)
Received: from zyy-m760t.mioffice.cn ([2408:8607:1b00:8:9db6:1329:3dfc:d33d])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dc6bsm224864135ad.10.2026.12.30.01.48.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:48:20 -0800 (PST)
From: Yangyang Zang <zangyangyang66@gmail.com>
X-Google-Original-From: Yangyang Zang <zangyangyang1@xiaomi.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Wed, 30 Dec 2026 17:47:59 +0800
Message-ID: <20261230094759.2013978-2-zangyangyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230094759.2013978-1-zangyangyang1@xiaomi.com>
References: <20261230094759.2013978-1-zangyangyang1@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiqIE-000000005KF-3XqI
Subject: [f2fs-dev] [PATCH 2/2] f2fs: relocate dirty segment after temporary
 curseg switch
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Yangyang Zang <zangyangyang1@xiaomi.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_do_replace_block() with recover_curseg temporarily switches a data
log to the segment of new_blkaddr in order to update its summary entry.
This can happen during atomic commit, atomic revoke, move_range, and
collapse/insert range. For example, atomic commit follows this path:

f2fs_ioc_commit_atomic_write
- f2fs_commit_atomic_write
 - __f2fs_commit_atomic_write
  - __replace_atomic_write_block
   - f2fs_replace_block
    - f2fs_do_replace_block(recover_curseg = true)

The relevant sequence is:

f2fs_do_replace_block()
- change_curseg(new_segno)
  - __remove_dirty_segment(new_segno, PRE/DIRTY)
- locate_dirty_segment(GET_SEGNO(new_blkaddr))
: returns, because new_segno is a curseg now
- change_curseg(old_cursegno)
: no relocation of new_segno follows

After switching back, the segment can have invalid blocks but be absent
from the dirty list, until another block in it is invalidated or the
filesystem is remounted. GC and SSR cannot select it meanwhile.

Relocate the segment after restoring the original curseg. Keep the
existing new_blkaddr relocation in its current position, since it is
needed for the recover_curseg = false path.

Signed-off-by: Yangyang Zang <zangyangyang1@xiaomi.com>
---
 fs/f2fs/segment.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 07de9478d9d8..76486ebc02ab 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4435,6 +4435,8 @@ void f2fs_do_replace_block(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
 			curseg->next_segno = old_cursegno;
 			if (change_curseg(sbi, type))
 				goto out_unlock;
+			/* segno is not the curseg anymore, put it back to dirty list */
+			locate_dirty_segment(sbi, segno);
 		}
 		curseg->next_blkoff = old_blkoff;
 		curseg->alloc_type = old_alloc_type;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
