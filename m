Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF96C606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 02:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NY68TjlY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JlNEX3xs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l0N2UbBL;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fq9utESr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=oY9Dc9cgaNyQuqijbSmPWXQHHdwsuFtFQVMt+VTRpmo=; b=NY68TjlYjeq/S2MwrTQQN8Ahfg
	8RXYQmH1uJonfWlsdA6N8MD14k+9l5Gc+t+cJyYw+XC9/oeEIYFYKO3dpDwI3W+Frxo1HFhIKoPX+
	xA6hYTweqft+yiY4ENP/HXMdrETNAEmBbq7UDIa4AoZb9vUIixQB7zZ7CPVdTgX1Tk1c=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZfP1-0000000082s-3feh;
	Sat, 05 Dec 2026 02:21:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZfP1-0000000082l-142V
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VR0XAYrfDxKA7e/SrQ0DBIo7TRr1djCG5AdLvIaATK4=; b=JlNEX3xscCgVLQ9T3QBGLW4tQM
 zA3AJvrKteE7wF9Um1Wzk2lCPxuBAzuEj55jSRlDstOeGN1DcB8c8wFoD4GtvH6B5fspPlQTnkpy5
 XVv4dhWWJpPK+hsVZfNxObp7HekkotcATqdpPWhQD9j1vY8Q58uUjMJOF6OKq3JRBDEE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VR0XAYrfDxKA7e/SrQ0DBIo7TRr1djCG5AdLvIaATK4=; b=l0N2UbBLVpvHLO9FghgOzsQq1S
 gbRDJNqadQpRz04th84/4avklErxf16QrpCp/vInF1Fvg/I/Gcy/sInVXB4x0K6AgGi1B60DDWtL5
 T3d+F8IXHM849kjunXMEcBvLh4iwinxWWzP5a7qIW4TfjPUEX5qAwGo4GbR1cNDEvuGo=;
Received: from mail-dy1-f193.google.com ([74.125.82.193])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZfP0-000000002ay-2qtK
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:31 +0000
Received: by mail-dy1-f193.google.com with SMTP id
 5a478bee46e88-386c336eab8so3356366eec.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 18:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796437285; x=1797042085; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VR0XAYrfDxKA7e/SrQ0DBIo7TRr1djCG5AdLvIaATK4=;
 b=fq9utESrEuKTS2XtuKYLtO4XS5oWdbvT7h6gzQVYKdSAVHkm+gtZD6xXpAFBjhH4HO
 2mH2mlkOSo0mNp04dZEv/4Hw8gBIBoxfCFdGF2MXodVH+CZN914Kq7XS0eJVIzekNhrt
 ChQyIZlb9MvZIM8PU5RxjP69+nYW3xkwhJfAzz+/ioFXMEctJkjgeje6oA5ctzudjbDh
 +EILmn8fbsRhqS8Y3VzbpK8o0qTOAhxxjXhiY0rNiDiIXhJSPaXeU+G0Fv+EzLzkhvW+
 7rWQfVH3UmLZVlQoowYz2KA3pcqZid6cE/su+PZTsYUM7VQW6neFaqneB4MoCBEJPwJl
 z2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796437285; x=1797042085;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VR0XAYrfDxKA7e/SrQ0DBIo7TRr1djCG5AdLvIaATK4=;
 b=A10ZkIsWHEBqHPNmtEi8y7VrJatPLh+Ut5TaR6uEH4vF4j7YmEaHs8QB9ddSgbUELt
 V3Q1yeF/3YGPraraLAx8aIUWzV+gNZFrTLKdzSIXtifsOzVHhuVycMbljvsADMTQOKLl
 VHbBvUjbNxy/BXNmxlBdw3sN3H3fOcqr59ZSX1/UchFSfE66Qyq71VuuIusxqLgNKy44
 HCFzvRYw3dCciERIEdesUj1YU8nhrC0fvS3BffkiMQwcww3bGkXuQLN51vczSy0YzQEs
 akddHN1AOKYiHIJCzUWEFq1w9UoAjQp+g2kDhQo8sVoToi7ay0LxAXFdE5uFfKX7qpTP
 GdJw==
X-Forwarded-Encrypted: i=1;
 AL+hErFz8d8Vde5aaLRrgv2Bey7uFF9cSEGdRDK4R2pwcq9ok6O9GKn4edXfiLnqksZtzl+9o2r/uy24ABGSQjNOOGPB@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEqxKHvR7tMvUdeZD1iB5DLTQwCn66ZugaMyvBDsEnMPGGASpN0
 SPwaY7Kopr9bXUZ3lfBRToFa06Enjp4Ij1EgXMQ/VpaLQOfJB5G8WIqL
X-Gm-Gg: AZFdTZdkRRqJA7X2WY1ppmKEANAN54/WCO1ufxDKs5PPEOLi3Kq+vf3jMTS0lzm65F7
 F1mesgyEQjjoE/dHBL5ZwHWh3vByMMFB1UXrKStl3ILMWDRRsG6t2QG1VuYbJeBduoPmkM+dCFP
 7DNbLxoAsaFaMoEA3hifTBo7/x75bMY+s0g1GC3Y/7oIVLDN2JEO7scKJeYI9mIX82CTKzpDeAX
 Mw0jV1qmo/+fo4ZDx8xuLleWwYsmtQOgaXE5HrWBz17Vx0x8ctLTS7pAWfLVRfPWpk/futhhYTO
 BTuHa8yA7gocua28sS9AA4r9bbsB0URxRe+JPAUVoSJ2mszMeFAuq3qb9PVTkbpII9n1m0plfZa
 au3prFRTBXaZZsxHQNJlCwWD/dMSRMXxdlgSYQRBzaFxhrOWT6uNguF61SxfFCOx2SE9nnZTLiV
 tPevbnsLfzt0jD3KqdrXFj5s4EXvmCtrwIU0krweCEL66gjUQ6hmaTjeYErr4NHvOtWkjHmaaFW
 6B1WnB6MYN0ijGf3YgkMOKdblZtwE8M67ii5ktGFwufW+ZPa3u1CKh1wuqTvluijcM4ZuEboovi
 NbtZ4oQJNTsN/jHDTGD4FRr/Tq0R6awrW6N2NBAy6PDdicR5L6nBdReK+PIHQdu0Aac1uumKeV+
 dNPhgY5gQEYs+dvLwppfDy/uxTi9mGaE1izqUUy9A
X-Received: by 2002:a05:693c:8212:b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-38742d6a693mr6764269eec.15.1796437284951; 
 Fri, 04 Dec 2026 18:21:24 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm15373886eec.11.2026.12.04.18.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:21:24 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Sat,  5 Dec 2026 02:21:09 +0000
Message-ID: <20261205022111.49900-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xZfP0-000000002ay-2qtK
Subject: [f2fs-dev] [PATCH v2 0/2] f2fs: zero preallocated blocks of pinned
 files for unprivileged users
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: dennylin0707@gmail.com, lizhijun3@xiaomi.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate() on a pinned file hands out blocks without zeroing them, and
any user can pin a file, so any user can read back data of files that
other users have deleted. v1 required CAP_SYS_ADMIN for fallocate() on a
pinned file. This version zeroes the blocks for callers without
CAP_SYS_ADMIN instead, so that they can still preallocate.

Patch 1 keeps the pinned log from switching to SSR while checkpoint is
disabled. It is a fix on its own, and patch 2 needs it: the blocks are
zeroed one section at a time before they are allocated, which relies on
the pinned log staying in its section.

Patch 2 zeroes the free blocks of the pinning section.
f2fs_secure_erase() is not used, as it works on blocks which are already
mapped to the file. The blocks are zeroed on the device, so an encrypted
pinned file reads them back as the decryption of zeroes.

Changes since v1:
- Zero the blocks for callers without CAP_SYS_ADMIN instead of refusing
  fallocate(), as suggested by Chao Yu. They are zeroed before the
  allocation rather than after it, so that a concurrent read cannot see
  the old data and the blocks which the file already had are kept.
- Add patch 1.

v1: https://lore.kernel.org/all/20261108075357.43331-1-dennylin0707@gmail.com/

Hungyu Lin (2):
  f2fs: fix to avoid pinfile fragment on checkpoint=disable mode
  f2fs: zero preallocated blocks of pinned files for unprivileged users

 fs/f2fs/f2fs.h    |  1 +
 fs/f2fs/file.c    |  3 +++
 fs/f2fs/segment.c | 40 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 44 insertions(+)


base-commit: 029b14ff22f28fddba992d58a216d30bda45586a
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
