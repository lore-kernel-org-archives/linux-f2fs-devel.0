Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6B7606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FOvORV7Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mcqATHpP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EU1EDXFM;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrpmQMWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=znEC7UW9zohELi4L+O0hk8uY1HVXAvDtri5QBGKu9Kc=; b=FOvORV7YF6ycWYZ3JSzV5eZIAV
	NtAB86PC5EANaip02t3p3P7FbYnVBL279kzFwS1r5As9FSw5dt62XNRy1bR2wccm5ZrMwQSUT5O7f
	+f1BKEo7QwTPml1Cg+2Fty8a2nRAzaEGkx+X/4IlV/RekF2tZhdwzRytBXPDuiixPAUo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaZZ0-000000007Kg-2Sle;
	Mon, 07 Dec 2026 14:19:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3_r4WawwKADcciknlTdhpldbZhhZeX.Vhf@flex--jprusakowski.bounces.google.com>)
 id 1xaZYy-000000007KZ-2UYr
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:19:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=; b=m
 cqATHpPT/t/yRfvOUG0nmblVpJ3dtgNnGZrpnK2vvL0uK4TOdGCVSoMlpm5Il2ILMXAeQVf4Pah+d
 OQsosY2AvryQasJzY6/TuYTi3RfkJ/ByVcsyA8BZgvtJFAqrmyQlL8Scx9iHgKTxxx3Wout9TOZD0
 f5qNDgisNA+AoZTI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
 In-Reply-To:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=; b=EU1EDXFMvOgTDqYFmh3SYtV2su
 eooVOpcEk9gfm3BdG/+2UJbP1IOxHs9A8HzMJ+X4ju7siPAywlWhHTeeqOSMz2ZmsD/E7ogHf2u17
 kn2i5sgtaSa/MqJEViEusRvKw6OqNUiWmtZ4aUGKugVoxfSjgOlIjeQuGx8vz1VtxmT4=;
Received: from mail-ej1-f72.google.com ([209.85.218.72])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaZYw-00000000293-0EMd
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 14:19:32 +0000
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c5272cf6821so217987366b.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 06:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796653163; x=1797257963;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=;
 b=QrpmQMWhFVMJKjwYTVm7uyLW9VkIfaGqH2zyImMkkClMy1OU40CVe2ibgJPcB1cp9q
 TxUDNdccLF+GuXQQN9d95hF3AXWECnleLW8rUHRolctWQqR611LkXX9goSeJUBuYxMHO
 5GXliZd02byi+u/NMQ9lcvn4I25OmBWohWLa/SRb69OYPqk5b0cGQksGDcm4+UVgsSim
 PFwNKxaIP/tKUAGXJvu/uONt6Z+aDpQ0G9LS83dpKGy53BkU24tgKq4UvYWX9vks7TYj
 /IeNbCtLGyVQUHWttaJIq8avaPbwh+pPSStCiLbT1kuEwKECBEwlW0YmIfDmsA7W4ZS/
 +uIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653163; x=1797257963;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=;
 b=qXxUbQIHiNkDM+ZigNgdqxog9YzOHdbBEKg8sNoeGlguP0DR1CmmT03/vraQ4oAfFQ
 k2SN1eSEoYYsH/RD1rQg1eJ84Fl97j7Tkkh15aE4H47mkNdYXbreA8mcTsntOJ1L4wad
 s42qAivMD0qOh+kUrzHdGFn/RABqQ3HclFQKdqdzPEqT885yvedKaamB4f239d1/7Wtg
 8t53MoSji886leeszptoiObf6TN8ldPtyVKqNAXbe4MYyYdWpzfJ09YX1nF2RYx02Kaj
 gtS60Q6bmAlUnkWeLbaEdD28sy8K4PYbzGaMkHkKSCslAnPEcOtBIMiwpytW8Zeb8Onp
 O8XQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEM1qBLDDfm3p4dZJw/31iYzGMX8mHsNlWHl5KqMZxQ+mWNcZkJnkDuRmsftkcXaUtP4PuM+2D0gUN2ydYnRcQW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEcncMZz93u6e7W2t1r1Y4ptMGa1mxjT1kLp0u7zfXIEyTDnKlQ
 8PL3O4J5mSgUVEhWfp8Eerg3p7xJuDDQnyMmyT9D7Td2PABFcVEmnWTfL40KNfvizzpi7dkcsfw
 9ZmI/wzCzAKUKs4LeEtUbIAj1gfSjng==
X-Received: from wmjl3.prod.google.com ([2002:a7b:c343:0:b0:4bb:76bb:3497])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id
 5b1f17b1804b1-4bbfb6ebb72mr88757025e9.24.1796652798242; 
 Mon, 07 Dec 2026 06:13:18 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:56 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-4-jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaZYw-00000000293-0EMd
Subject: [f2fs-dev] [PATCH 3/5] f2fs: keep old block address when
 out-of-place write fails to allocate
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: Daeho Jeong <daehojeong@google.com>, Eric Biggers <ebiggers@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If f2fs_allocate_data_block() fails, do_write_block() ends writeback of
the folio without submitting it and f2fs_allocate_data_block() sets
fio->new_blkaddr to NULL_ADDR. f2fs_outplace_write_data() then still
calls f2fs_update_data_blkaddr() with that address, which replaces the
old (or reserved NEW_ADDR) block address in the dnode with NULL_ADDR.
The block stays accounted in i_blocks and valid_block_count, so the
in-memory metadata becomes inconsistent and the old data becomes
unreachable.

Only update the dnode when the write was actually submitted.

Allocation only fails after the checkpoint has been stopped with
CP_ERROR_FLAG, so this does not reach the disk, but it keeps the
in-memory state consistent for later reads.

Fixes: 7d009e048d7c ("f2fs: fix to handle segment allocation failure correctly")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/segment.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 84fa9b95de82..60b5316d40e2 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4276,7 +4276,12 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 		f2fs_update_age_extent_cache(dn);
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
 	do_write_block(&sum, fio);
-	f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
+	/*
+	 * If block allocation failed, fio->new_blkaddr is NULL_ADDR and the
+	 * folio was not submitted, so keep the old block address in the dnode.
+	 */
+	if (likely(fio->submitted))
+		f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
 
 	f2fs_update_iostat(sbi, dn->inode, fio->io_type,
 					F2FS_BLKSIZE(sbi));
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
