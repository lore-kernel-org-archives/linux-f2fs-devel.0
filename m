Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919AD606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FQwY1Vv8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LAPIoaZI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H3T2kuZ2;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCddahDf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:MIME-Version:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=52/I78FnOb0SxDOkEzXEn3HfMDpoxkd25hfLixJ3UvY=; b=FQwY1Vv8IJ7JC07lY+HKPQKQj2
	BrqlxmLQcMlJ4VRt0vDLSxVSbrRX3zTGVrOyaW3Ojk+CiEZw5/n9KpLxpL+ydDvZ0eBTeUyQNxUZW
	gT2bVzBpUycAtmme2UpigqNPtCh9224UX9WhieGpiIV4F3IqEc2jvJMJnf1cvwDJe1kI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xixbw-000000005Mv-1iSN;
	Wed, 30 Dec 2026 17:37:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <mengslwyts@gmail.com>) id 1xixbv-000000005Mo-2v7Z
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 17:37:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IDcJ+fis++NL9xuHg16snPujdqov9iFZWU8xgdOyN5g=; b=LAPIoaZIhyyAnpkMSrjFAjm05G
 T9zADua6RZodDVxXqNTzcakeyTrftqb39YzUiGyp/4sDn/FF52d5khLCTlQhQKCMlVmevsan6Iyvj
 1VMTnbRP85M5hdvLsIrheU2QsAXb764ZlN5xOJdrfQlVXuMuHTqps14o1x8ee2DOeQsk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IDcJ+fis++NL9xuHg16snPujdqov9iFZWU8xgdOyN5g=; b=H3T2kuZ2bpbZGOB3wMU1ReSJ2S
 OjClqCmE6i8311/GvVbcKB053Qh+fsZ6OPwFsvRAY+HIXTZ8iPNx6Avjf4UMq1C+k+k7TIIlGJOhH
 bhQ0yJFMt+PCPvrp4S7xWpd0DUcqs4yknq9tdoQy1BlJu0FBxbJe7GemvJDX7gfbiD9A=;
Received: from mail-yw1-f180.google.com ([209.85.128.180])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xixbv-000000006eh-0wxq
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 17:37:15 +0000
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b8ef564b45so60755677b3.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 09:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652229; cv=none;
 d=google.com; s=arc-20260327;
 b=PXE//u16ni/xE71qe9I5bWHhWvVAqL5Be5wAbYHKVegruFswn5miw9F79HugbYG4iR
 DSeVjsYlLTZFlcmK2+busRDac2GlXMZyCbNd1+Ewy9udnhkPc6A0ju+SnmOe/KvUNuF5
 y1ooDst4ujIQYD1cujbpivrDYriFrFxbTpKkNn+o+vMSnYjUIXvuPglrOMZBQ84J4bBu
 CHyZwx78Pa0yC10UXaiVkRZ44SigwZY9HillivobohIVBdM1aApjysUBDjauAHZ+2Q2z
 sJhKnL1APLItqvxgU4+atX03Vdw/tkZTEdUFvl8oDw5oxOE2feYDI5GmcfTyivVJBGaJ
 hp9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=IDcJ+fis++NL9xuHg16snPujdqov9iFZWU8xgdOyN5g=;
 fh=x7ylH2awACPlO5K0mIyEEqj95Pbv0jlQ+LEo/QaiugQ=;
 b=PB6Tz+uZYF+3fTrUalmEimiAnzYYEwalk0AOSantdsCvHy7IJgE26CsH5NTH2n4obi
 xGoNzXoBPPWJ4grl7rFuxiUOmxqQhA5tozLRpcVLPEG20MQWbIaHpC2AT0DPnGWwnCF3
 gLa88m65+ZNJ2T4iTcbFD79aHJeEvw7E6xnuvGGthojVgu/Ka4FwPvO3LHdP/KwW5S4l
 cUaJ9BneIfVdq3/FZbD7/IfCvhU368cpZcaEWGgL9gD6KZCJ84ENAfSlBoYivS6I1G7o
 S3M9X1ol2BW4jpMKwpe1ecvBsh42x8sWsj7cxtUFZ4JuG+Ww4Ypi6VX+b7adSNswGPia
 Vwxg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798652229; x=1799257029; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDcJ+fis++NL9xuHg16snPujdqov9iFZWU8xgdOyN5g=;
 b=xCddahDfxUwZGFo193t9TwDqMguddug+JnLjQpSVXxdIca4yDixlPkdVS2G66WK6td
 Q2IfQwVWhyiMbZ+Hw2wVWmOth3cJpUzl84a0Ag3fSkiVVk+g/oEuW2jf1G+QhqPS1P7E
 UWYMpy00sfUmKSYrTqLAEu3IIaVyIUNjRFXKK8UsClej+AKqXmZ4X3JgQKwW0dzgHKl3
 v0IFGTbftAbzy0S7Hrn+KxonKpR9aoFQpPdFzBaj/kPYhgisZrNRKJ5EaDawM7sb773k
 KMcJyCTws0K43KpRdbvf/dwnNZf4EAilTgJCWAOoV3xAQYPaoTkkzGbwqNsBs0IIeYTH
 b+wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798652229; x=1799257029;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IDcJ+fis++NL9xuHg16snPujdqov9iFZWU8xgdOyN5g=;
 b=RifdM5ydCIB93gRdLw4eWEeruusxdCjSpIzgT3i/r7v8uBAk/cslMJWEoDI3Y2l6az
 LEbfTAtk9kV4illxPwTwamU82Y6KcE/pONYX7rr/0VN5l4vfg4DAFEBLHSRqweiXvVas
 PAdYlPDg/8lAZXQ2jLol7cvnzRUPyz2mOEvyamohcYywReecEMjthbvyou4a9P2sgM3A
 T+qCURVur+GoB7Fi4z1UY3hD/Zpz7lw3alYIFwEJS29bCVUuezLV1lcu+DhrYaZCfs21
 d6S6ypIbqEaduVzdzt9H0JDzgbv3/kpLfzj/yCylUHeLtiN0nLXjEilrPoozeCm/aYWw
 4yuw==
X-Gm-Message-State: AB4q+uEyvx3W8uqo2ZtpZ2LLVKOd2QSi8fCsGo5ft3wsyC3YnbwLbRCX
 715DaKothjD/Q9UUaZwrs78sP/YldzucVP9Und1Lzq2ODsp9tQ96NIFvgnOTrrL8RURFekY2gAf
 S+1UyLjiIwLbXNMSBAY4q+yYmZIAB+ig=
X-Gm-Gg: AZFdTZdwZ+y+dt/XbIFMUFZGHPnUEZp0fkTgSb4rzEJho1x1NRvUvI3HJaOlrVKDeb3
 DphgDxRRBQg+3eNDoZWp+1LFtq73pKFndiCaE30/WFuuaNMEiHFiieqrbpr3EsExby1xAF2+v8Q
 TydQwSBRLMi5Q9cONbq3XlDcxVtAvyElrA/u1ls/ibXVGc68CRbDGnhHpR9zotUFqe8wjwOCyLj
 Twk8L6FneVqMmdJOHT4ezD2+0uHIjDe+bpoEWGXhn6ORw/bE+/hD68pB32mtCbe6Sn3zdwbfPC7
 nRPO+xR+8fa5sHZFf3BOB0xfZl9nl3+2uFxa1qKqfSbYSf+B3jA9ePN8m+Td3SWxrWHdpdw4CqV
 gGy1VF1LejpptMWpGp7fh1/agvNv75ABKOUy0KZc53u/C2d03xXypjTcLKg==
X-Received: by 2002:a05:690e:1349:b0:67d:c7c7:f906 with SMTP id
 956f58d0204a3-6820ebc1d49mr7065758d50.158.1798652229338; Wed, 30 Dec 2026
 09:37:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:37:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:37:08 -0800
X-Gm-Features: Aa3M54qE9338T8OQBviQbG8SfFumoe8H0N6hcznTsSimdFz2Q5AOhKa829tz294
Message-ID: <CAGutVTPWB2RU2+_DyChcA4ByNYLzQQKYz3kBKSangZtzjxYSrw@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xixbv-000000006eh-0wxq
Subject: [f2fs-dev] [PATCH] fsck.f2fs: retain SIT journal entries after a
 shrunk tail
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An online-shrunk Android volume can retain empty journal records
beyond the new main area. Discard only records with no valid blocks,
compact the rest without truncating later entries, and reject nonempty
out-of-range records before resizing.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 fsck/mount.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/fsck/mount.c b/fsck/mount.c
index 441122f..fba8fe8 100644
--- a/fsck/mount.c
+++ b/fsck/mount.c
@@ -2660,7 +2660,7 @@ static int build_sit_entries(struct f2fs_sb_info *sbi)
 	struct seg_entry *se;
 	struct f2fs_sit_entry sit;
 	int sit_blk_cnt = SIT_BLK_CNT(sbi);
-	unsigned int i, segno, end;
+	unsigned int i, segno, end, kept = 0;
 	unsigned int readed, start_blk = 0;

 	sit_blk = calloc(F2FS_BLKSIZE, 1);
@@ -2707,20 +2707,31 @@ static int build_sit_entries(struct f2fs_sb_info *sbi)

 	for (i = 0; i < sits_in_cursum(journal); i++) {
 		segno = segno_in_journal(journal, i);
+		sit = sit_in_journal(journal, i);

 		if (segno >= MAIN_SEGS(sbi)) {
-			MSG(0, "\tError: build_sit_entries: segno(%u) is invalid!!!\n", segno);
-			journal->n_sits = cpu_to_le16(i);
-			c.fix_on = 1;
+			unsigned char zero_map[SIT_VBLOCK_MAP_SIZE] = {0};
+
+			/* Online shrink can leave empty entries from the removed tail. */
+			if (GET_SIT_VBLOCKS(&sit) ||
+			    memcmp(sit.valid_map, zero_map, sizeof(zero_map))) {
+				MSG(0, "Error: Nonempty SIT journal entry outside the main area:
%u\n", segno);
+				return -EINVAL;
+			}
+			MSG(0, "Info: Skip empty SIT journal entry from the old tail: %u\n", segno);
 			continue;
 		}

+		if (kept != i)
+			memcpy(&journal->sit_j.entries[kept],
+			       &journal->sit_j.entries[i], sizeof(struct sit_journal_entry));
+		kept++;
 		se = &sit_i->sentries[segno];
-		sit = sit_in_journal(journal, i);

 		check_block_count(sbi, segno, &sit);
 		seg_info_from_raw_sit(sbi, se, &sit);
 	}
+	journal->n_sits = cpu_to_le16(kept);
 	return 0;
 }

-- 
2.53.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
