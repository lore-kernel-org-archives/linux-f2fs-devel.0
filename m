Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E276606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WxgE5egC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i7rhRq/r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FyB1CjEW;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9Recukf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=kiU1pIKdo/sQw/RlqEchFyvBI/POoJAchNjvi5Q/u+A=; b=WxgE5egCSmTDcUoumhXsifzKkj
	YPf4OYOZtMce00gZtm5noK0CtPHErnBVtAkWYME/+lGFjDHku8hzZenowiKMTD66Hyl6PfbRbNefy
	aAu+7UxyBIt2WvAct5Gtn2AYas1Qt90LnwOIG0iU3aHUv5h4ahJPNorvuE5K4LNTA0xo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xh20Z-000000002CD-3rsA;
	Fri, 25 Dec 2026 09:54:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <vineet789thakran@gmail.com>)
 id 1xh20Y-000000002Bz-28PM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:54:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9ZLyOTQd3XuPxsEjj52aU+1hc9RkBFQKkJZrJtdfOao=; b=i7rhRq/r7pkwSnaWNEjMsx4NoE
 hVAt090abWlGCyJNDO5cxN6JHDCpCnZfkXU73h41ggdqh/HRu8giLgJYZN2ASxWl+67KZBMqehZAi
 XoVEVQ5kiMudERv8N6FBjZugOpG+PtZd+Hd0f0dfYPsD/w+HtMzii4XRR0hEm6U3vq3U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9ZLyOTQd3XuPxsEjj52aU+1hc9RkBFQKkJZrJtdfOao=; b=FyB1CjEW1STOUPD91ArQcoW0lz
 O+kZr1tikQ85dcllQQF0h6lxJCDbnAytUETnoWHsbt8zomt+WNKBwkI5KE2s9kNO35cfH/2alHOE4
 cBMeDdsNNDCH1HmOSyQB2CMxEsWxElllIw9KPQfyGIviDOvbWoSvMHQ/w8zqkBAqX/OA=;
Received: from mail-dy1-f182.google.com ([74.125.82.182])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh20X-000000005Pd-416G
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:54:42 +0000
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso5805996eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798192476; x=1798797276; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9ZLyOTQd3XuPxsEjj52aU+1hc9RkBFQKkJZrJtdfOao=;
 b=i9RecukfzNLTWSR/urShqE/Hsd1RhpZzO4/65IcW+cAuFruKEZnZsSNBSKeyFP7gvG
 IdzWzEparEpJkrq9Qg0mpSUEnXXaM9vpqmgE7ViEXe69dbAUTArlZ2Eafe8ftYG5tTia
 KL8YxO/1CwekK4pC/fgHMqk/ymRph8maTcgZcHxUm7PkKLoiDKnnQqTQEvUpTux9/czB
 FQ1uEVmGFdKjs+R/KApkzuu65GYjJwgOAQzwpF+M4oVX4Es9fu4oV/HXp6XJZtKMpj1E
 iIt014xtXCbVYw67rYlOST/GTiuVhSuNI1fcDy3jOtwg1Evi2KviCOaWZ2TK2rfhC3ua
 Pssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798192476; x=1798797276;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9ZLyOTQd3XuPxsEjj52aU+1hc9RkBFQKkJZrJtdfOao=;
 b=lvXOnz+OGMim1v/ePO4qlYNYWzr/WTxB05vWqJ7SC9aBULZEpjxHFY43CZiT6D7Ulr
 4ZgfAHKlu9RIvnZYDQHYVmcLOKfAMLwnmGxi6i74rWiPtnXCPAHCK/siwKPAFSUPdWGi
 0wZApk/YX6xNRmqEOyuyQbfjjecGFXR8v6Zqrm1v8bFU3uU9WIPtuMbq8T44IbtkWvit
 BJ+REAP6z31h5Fdl9RJXAj5sAwLpCY9nk+PIZqpXf9oyY1s/pI8eqtl4awo3X1hGzvc/
 1sVzW7f0oE9Ca7T76f9VoIKrzrfPp99WRXQ2MAk2EIK7dUVSoozzjbpfYP/hEnvWMHZp
 QOIA==
X-Forwarded-Encrypted: i=1;
 AL+hErG0uDaf3Xj6tnBS0iOOgzzmsKMB+b3x9e5WG5LCbtfDLQhbqmQ8V8CuCu/jXjSKF8u8eNoOw5NvWPiEXcltarqs@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFvJvlcpYCYChCYe+T5U6XRCAmBUUazvV7U+jF3NOKxmGcpWHNo
 FK3YRkbS8dOdMfgU52vLICZbzn5joJc6cnOrM9D/u6TJxsXwS9z7qmv4
X-Gm-Gg: AZFdTZdVcy2ahtgi54Fyc1ynG/CqPzfdw3+cViAqsntV3jWrs9PwnEWbWDbhclYdtjz
 4qBnvCG2zckrbTrEN4FSPeVdln76AUTCkA4e8ROXSdIVL+n2uNVC7t0ItNCm+IslvjMbXE+t4Bx
 EufWR1/2/8Ejf/9EUoHxucsxLdATbyN3403OViS2Cx7Slq+ieRZOdfyPeO4hNioPE7zh/gpPBRX
 PgVH6t5/KUqvicGz4tLeljJW1+1QXzTxtbdHlq6qEdEN/wOK1NXQS075fRdfXc4ID+OGS5VDadP
 gj1XYx3F9D4JcxabWkCW5eEAS3J/iZRsrihaeFBLPnDtTUCEzxdnhlzCtVR6oDAhDyM+Mw2SRXw
 nIUUL7/cYSfXt4Tu1Iqi0EpF4ZdGWktUodRZNQcj9P3wi+qIRjKF/KE+r9r9F1KC6CHfWIndE/g
 UFYHfhCEVnLPBL6NlHXd3q6BU882YYWOgIYhsV8wcxrN+DYqLg6Nr4e9kOM5OhypFQSD41xRiSW
 zInvvEwIUFJFxMv+Zbd6m5tVZVSZYJbxuRT6vwCTjXAOxKJNd9ge4oECZGfdjLFcE+EfCTI9AoF
 y5SStI2FM0q8unHl5NSxuE3MYe3bQvnWeuSO2+WnvDKXmoB5QIxDNElwzSgb/Q==
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id
 5a478bee46e88-38b278fefc4mr18487198eec.26.1798192476153; 
 Fri, 25 Dec 2026 01:54:36 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3652besm61100174eec.19.2026.12.25.01.54.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:54:35 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Date: Fri, 25 Dec 2026 09:54:15 +0000
Message-ID: <20261225095415.239410-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh20X-000000005Pd-416G
Subject: [f2fs-dev] [PATCH 2/5] f2fs: avoid overwriting data past the
 requested length in MOVE_RANGE
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_move_file_range() rounds 'len' up to a full block when pos_in +
len lands exactly on src's EOF, so a partial last block of src is
moved in full rather than being truncated at a non-block boundary.
'olen', the length the caller actually asked for, is left unchanged,
and nothing checks whether the extra, rounded-in bytes land on top of
existing data in dst.

A caller that moves, say, the first 100 bytes of a short src file into
the start of a larger dst file gets len rounded up to a full 4K (or
whatever the block size is) block, and f2fs_move_file_range() goes on
to exchange that whole block, silently discarding dst's bytes [olen,
block_size) even though the caller only asked to move the first 100
bytes. The ioctl reports success and does not grow dst, so the
caller has no way to notice the loss.

Reject the request instead when rounding would extend into bytes of
dst that exist and were not asked to be replaced, i.e. when len was
rounded past olen and pos_out + olen is still inside dst's current
size. The call still succeeds for the common cases this rounding was
meant to serve: moving a file's whole, unaligned tail, or writing into
a dst region that covers or extends past the rounded-up end.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 fs/f2fs/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 52d645c3ab0d4..f79b625917634 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3596,8 +3596,11 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 		olen = len = src->i_size - pos_in;
 	if (src == dst && pos_out > pos_in && pos_out < pos_in + len)
 		goto out_unlock;
-	if (pos_in + len == src->i_size)
+	if (pos_in + len == src->i_size) {
 		len = ALIGN(src->i_size, F2FS_BLKSIZE(sbi)) - pos_in;
+		if (len != olen && pos_out + olen < dst->i_size)
+			goto out_unlock;
+	}
 	if (len == 0) {
 		ret = 0;
 		goto out_unlock;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
