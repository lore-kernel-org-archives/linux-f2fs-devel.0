Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4DB606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=itgRNuty;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HampWGzu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GBkuNpoo;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKXDyacH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:MIME-Version:Message-Id:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GHbNy2pyn1rfQpJJd9LGqWSAnS3TP/hQ0LQ7XdM9/TM=; b=itgRNuty14gzwD7gqa4iwl11qZ
	V8v74wJc85ttGhBRUkh7hbWLqOpw+AQFnIrfj+SH5jgP9qEeJjWCqhu6tP6RI+sx6bPOoS7POeu/i
	rS9I9DCQd13r0PoOKUEAOU7xUROnyhLXQbTbuc/pzWhcD72Quoefeytb+NgBJqqOLOvg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xggNe-0000000032I-02yG;
	Thu, 24 Dec 2026 10:49:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+daejun7.park.samsung.com@kernel.org>)
 id 1xggNI-0000000031l-1fMi
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Reply-To:Cc:To:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DCJe9Qq736wry7ukj9hOeIC7I2UcRqKyyXKs+NLgf+8=; b=HampWGzusmvm3siERVE03Es/1S
 1IN2ZbHRml6S2nBA2HSY7OsdDyu1yIcPw1nfRygcionutJD/zpxhZt/p4aPOo7JByyJYxjaA4nCYW
 yFbbSGaH6WE1tHXpvzSiJyVPJGIjVugkk3FsZERNTmRwNNZdTYN5/g2S9VfduhNa93ss=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Reply-To:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
 Message-Id:Date:Subject:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DCJe9Qq736wry7ukj9hOeIC7I2UcRqKyyXKs+NLgf+8=; b=GBkuNpooQq4Ko5gW6pM+nIzDV0
 CY0qDcsFa3ysGy2w3f7qyc/XoMTA5hgFBGOj2b0i8WI8sSOqLpQtzSifzvBuluJZjv+V8uzDg/ZUe
 i7K11y5l8tzFxomAQzz2R2x4k8g0GUoqhkFMgyeRVi7xtFlKdOlKMe6dLWWUOAt4OTVI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggNG-000000001cd-2hKu
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:48:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0049F601CC;
 Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798109316;
 b=hkK4loOfVxfKj59MdIkWShf0niFcCctlKij3rzjlh1dC/Jp6m9JbJZZ/62uKm9DhQd+Q
 qawamvHzsSdWeEi7pC5i3B9mVIfVUCvSwHn4+lIA/dxz/jSaUdEH8KwEUCnox2WLI1AcI
 w3tJg1WBctRwor8ZfCCzz5eJmzHL39jUZNXblmVlm6ClEWw0zoxj6AOKfjLiJlEphmPJH
 tctcK7fjfmC5I1tSKEJN0veuj9B6cvpy50tqA+U5MPiHQxV9z4PBBenK/PikWsFbFnILZ
 qhlEnyuReUqmNgiA1TJPqHKt/xHPrvxPONeQCBiB8h8V1JJgt7ISodT1gnMmIDpP2zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798109316;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=DCJe9Qq736wry7ukj9hOeIC7I2UcRqKyyXKs+NLgf+8=;
 b=2sGHIclr/6reRiOQhT9m8LPLxf4NaIbivugZXPsBRvstBKkvt48P1N83sMN74BKR3Z3a
 IOpNoXoF8uj84w8sK9QIPxvz7aAHt8QhCHACaOG3PZeTzOCOIBtRxvzC2A1mNH7x/zDUa
 owxuNT78ZqdBKItCYVRPUz+1abm9sVnBujmEg/TqdFgA9uhYKJYcswy2/V9fZnShrbiPn
 41lRLESuCjakC+Bhq+yNvuwh9QaQp/HLJ28WYJ7YGACkvXxpoo45cUHARJqBswNc2UtSD
 z4eVaL24vHh+7FYvrJSl5EajeYwoOJXBgVzdh/w8+j0P5A5rEzaTDE+bRs8QUo67RGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 388351F000D9;
 Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798109316;
 bh=DCJe9Qq736wry7ukj9hOeIC7I2UcRqKyyXKs+NLgf+8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=FKXDyacHTu+2JkvyWql/FQb/6rn3b8ddT/DoVHn9XAY1+xbO7vzNUPIUENT5H7+nS
 wfOMTDb3ejxY6jf3uDC1ZFbJ/ZBAW+eZYt/amz0rgASemcu2q/PQ1nkUZcSh0kO2Fg
 OiRFa5Ue5koDzWv2/DxPOj5VLrKgq+1z7q1WgdJ02G3WP55W+4BEKcgwSAsY7ddOX/
 k7453TlPcTfrQ5jxmCs42QTGaDNwblQcf/8Usg1GwmlbaP/5uSUs2GiTUF4eZ9UVZ4
 jor/k2e28HV8r6be4+fQcmVJHEpsGuRf20l0icHMgr7Mc7U5ljWrz20Wv2iMGkggFs
 wqyLBw2qthJHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8C686574C8;
 Thu, 24 Dec 2026 10:48:35 +0000 (UTC)
Date: Thu, 24 Dec 2026 19:48:34 +0900
Message-Id: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIL4LGsC/x2M0QpAQBAAf0X7bOtsh/gVedDZdVtCt5GSf3d5n
 JqZB4yTskFfPJD4UtN9y1CVBYQ4bQujzpmBHDUVkUchMZT1tIhz9gMbtp6kE1d3gQLk8Egsev/
 TYXzfD6Tp93tkAAAA
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=1195;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=P/zHpS5/D/HSWjtAbRTLVmJf0J0Xzkcr3ZBH4MlO/rk=;
 b=fMnG1ECHLnEZKBRga6HYesVWZ9hMkoz19yKoIqZS9hmT7SUnwnR2KoGXWjn5BVorG6/0kwulA
 yqXQ7DerVcnDmk4zTFwrzOvrv5wTjLk76EwvgRGSGucpmRaaejrSqsp
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xggNG-000000001cd-2hKu
Subject: [f2fs-dev] [PATCH 0/3] f2fs: fix lost flushes in atomic commit and
 strict fsync
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daejun Park via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com,
 Jingbo Fan <fanjingbo1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An atomic commit, and fsync() of new blocks with fsync_mode=strict, rely
on the REQ_PREFLUSH | REQ_FUA of their last node block. That flush can
miss a device or get lost, and a power cut then loses data.

Patch 3 has to come last. Without the first two, it makes node blocks
durable whose data is still in the cache of another device.

Tested with power cuts on null_blk with a volatile cache, on one and two
devices, and on a kernel with KASAN and lockdep.

fstests in the default mode, with mode=lfs and with fsync_mode=strict show
no new failure. They ran with my other pending f2fs fixes applied.

---
Daejun Park (3):
      f2fs: flush all devices before an atomic commit
      f2fs: flush all devices before a strict fsync of new blocks
      f2fs: keep PREFLUSH and FUA when merging node writes

 fs/f2fs/data.c    |  3 +++
 fs/f2fs/file.c    | 36 ++++++++++++++++++++++++++++++------
 fs/f2fs/segment.c | 28 +++++++++++++++++++++-------
 3 files changed, 54 insertions(+), 13 deletions(-)
---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261224-f2fs-flush-devices-742f9f059c2c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
