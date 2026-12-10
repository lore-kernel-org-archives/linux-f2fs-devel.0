Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3A1606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Y8fJ8eX4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DAO4Q1C/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FFKgkpmY;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfZXvrpo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-Id:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=dXLF6KArk9SBbiLB+hfffcMgq/rBtxKr8VVytlWE65Q=; b=Y8fJ8eX42RfYsLrH89rG6xCDBA
	H4/IOgaAp6QaheVUhvF4ILkB+VAKJgQ3jmeDO9H9iYg7KiGXNw9Ayx2Vi7Ldp28+Z5TetO94nlgg8
	Bq/Fxe5+bhfGaShObDybJC01NLCBeebdsh3yq5iOYKOKVBVa7IbcUqSV8m4s6Gvp3RhY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZCe-000000000AZ-0KnM;
	Thu, 10 Dec 2026 08:08:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xbZCa-000000000A8-3GEu
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=; b=DAO4Q1C/PSX/c0hgYXrifNxz2A
 qwtBGt0P9mIkQboSa167/f+uzqBcf4JofJIYV/yqpEZtG4PizXRET+yd/vkuDEH/lZYfJJjYlDLr2
 6rXI+eNHTiHxmE6Bv6waEtc6ZsCozLop5qhvgpL0hSSMWcOhUOvN9Wo0CkRyq1TdgtIo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=; b=FFKgkpmYDnzf+FoB0qcXAAx7Ps
 49Db7qg1e5KUVjpeizh7uxjXYgHWX97g0p+COq6szAnij+BAdoyZ5AY3dNkpB7aDFK8cIsks6mcs+
 o1WgTMoYq3smOhkVFbL8anhGrOV2BoIOY7cd0W2+0UmH4lBP62CojJov4KDTaY+lb2Vg=;
Received: from mail-pj2-f1.google.com ([74.125.227.129])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZCZ-000000004L4-1x71
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:32 +0000
Received: by mail-pj2-f1.google.com with SMTP id
 98e67ed59e1d1-3b83df6aef6so832315a91.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890106; x=1797494906; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=;
 b=BfZXvrpongn+GVIIASI/wpEzy3C6zV6Z8biQtHlGKTWv2FALesbuQ5Te1FhATRps/6
 I0uo+RBAPSG146dUO1x+B9ImsmNCeK5dZElgaDdpNv14thI3G2XvaYLu5TLW1QWFlWOR
 BsBEMsrqXoSOJBC6yDmb1vj2ylQ7XpYEpdS8XjTL6/i6VsrL+oF/AQNPnuDMieRESqpm
 0fQFG62ggRU0zixyctD9AB9vol/sG2/5Y9tAgs3yEPn7GfrhVPb+6VGWU+5wdZJ81fkM
 tFDZor86V3oKScjlTQ7NyrXIA81tkFljoNWCBOrMkhF7lAkp/WozX6tzfqQWob//Pqdd
 Msbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890106; x=1797494906;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=;
 b=Zu/wcB4MAuJ9djp5ya5+VBP9OamRTr3x6gbwmYIMnU84ArMJy5+HOmXfUMLukmLo/E
 0Qg0dEtezbm0fIy3TQERU2OTSywcV+f+k6vmT5dFRecb+Sjp5O10gfA+f4SvnN095wBS
 ZkhZZAhswHXAlB3WKuupV4lK/bAoZekScbd08z0GDcwo7MbplV4A9at7ujwKt+XiW5v7
 LD9Ji+1dFdygcfT7x0LRPKTdPjxSrAvLQu2y39/5CSfPF9lrm5d7fom1Dsj5IhMH0zcS
 Jm6ng7HnOYOr1jj36RrrDrVuRBj/GirZ1xa4b+nO9ywxaaPdN5DdJG78mMaVgdnhCAbj
 q76g==
X-Gm-Message-State: AB4q+uGmXNjtzg6c8OhMWl7pgkHd0kPrtgIrKiySNQzjwC5t0NDB26Ps
 YM82HeTM+nLQxbPR7AfRdjW7rToq+cStn1anLdhD0Z8649s077LGLBgjvL6DKEC3y6I=
X-Gm-Gg: AZFdTZeMIXY7nERZ01iUgHeb1qCAC+9On5M4Tepo/MLf6iCda9Vwgutfp15AJpfE2HI
 ZslWcl/QnDgIv8Z0gPHAFpTrUwMWQrNyKm/ET/XCurILakttSrFK0VT8dV4Dahcl9TyXmM1LOJs
 Vuu/SDloGwIRHH4VPEtZtQFuP97vcoEnXL57oi1vOOQC7MMnAJmv2uEoTbBtP52vTJjZo2MDAQm
 MMVDr1DtdCQ45X/s7W77cLL9i4MrsJwPcH8McRSVEJV9I8PsaoqgIR8k05nnCeADTJJkVW8h1XO
 ag1tkCj2l805fDUY9uFK02QWfKPQ2dW3b8kE3sc+yvNgTuGKZBjdHiqygSHlL+DWTj3dHPyMwYo
 loQLoS8ucPfdtbrvsIFBPCcXKbjtKoEFTlqha2a4iBKxuB2jjFza9TlQ6y1GfUoUikY7nbad7sE
 JhGGFP9xdk5Uy1RZMb4AoGZozmgiYIzwEy76DkuNURhmWkIDXrbWr34DPlEtz18D9t9mCY1IXwS
 Gbm/dKehVpyYWvapGOhe4N/S65x5a7GuUs/EXiRD0CXWG4VwKN58EnZgENedXEbzVkFVZKYipse
 9dIzWbAv69WAdkmlmGs41psokC+ATjvqBbmt34vlk23Y4Z6TWTctDCrGmfy/B1A=
X-Received: by 2002:a17:90b:270b:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b86f387371mr5285424a91.28.1796890105732; 
 Thu, 10 Dec 2026 00:08:25 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:08:25 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 08:08:18 +0000
Message-Id: <20261210080820.538533-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbZCZ-000000004L4-1x71
Subject: [f2fs-dev] [PATCH 1/3] f2fs: return an error when the entry to
 unlink is not found
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 Yifei Chu <yifeichu24@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_find_entry() can return NULL with a folio that is not an error
pointer, and in that case @err is still the result of the previous
f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
removed anything.

That 0 is indistinguishable from a successful removal for the caller.
Through ->unlink() it is hard to reach, because the VFS looks the entry up
first, but f2fs_symlink() calls the function directly and the rollback
added by the next patch has to tell "the removal was performed" from
"there was nothing to remove": return -ENOENT when the entry is not found.

This says nothing about whether an entry may be left behind; that is what
the rollback path in f2fs_symlink() deals with.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/f2fs/namei.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index cac03b8..4f93e1e 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 
 	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
 	if (!de) {
-		if (IS_ERR(folio))
-			err = PTR_ERR(folio);
+		/*
+		 * f2fs_symlink() uses this function to roll back a name it has
+		 * just created, so a missing entry means the removal did not
+		 * happen and must not be reported as success.
+		 */
+		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
 		goto out;
 	}
 


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
