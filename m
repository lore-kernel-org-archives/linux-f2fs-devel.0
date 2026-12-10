Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E6E606A33E
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IZh0qEYv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LTrUYPh1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R8Ga8MTm;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYUEKa/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=iP+oafPrv8ME8GRSgeOvFgBADeWEid4Pyrc5I+LIJGg=; b=IZh0qEYvV+SkzYrJ+Fij2ghLfb
	fxkk2aN+liY796UL3r53qfvrB9oyL645rS9QUpXwSM/ta6pXa6dzYZrU5OFYfliT2hnng94ZsLF4j
	dngq+HaTFr+NCKeBNtMm+++NZwFkEY5xsw1GVnluMfcLz9CQcFWmybM2t2l6/SqGKdQo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbZCZ-000000005u9-3FBJ;
	Thu, 10 Dec 2026 08:08:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xbZCY-000000005tm-376L
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=; b=LTrUYPh1k2aXt8rkG94wyHOuzf
 f7ulAFIfmDgTc8stYeFNJxjIiXDCb+hnTUvs4RGWd3RgpOiW+IOPsWnJ7Z2UhryfO0uP2IVB4ou+L
 qcRyx0y9nePzWC0D0nv5FMQNz9GAcXk09cy6BcQZcViHizqphl37wHeSAJR2KpvPTK64=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=; b=R8Ga8MTmkM0UPujbXy304WgfA+
 Lq90Lc87kdrM+1cZX8r7a/5pP+rgJtQIDJU4OYi2pltcF4NrSnwdFsPUVDTbQstRDoV+wyX2mxmSD
 tsWLXIf+fIVtos1NE0aCoXRD2s+GZMUSwxvzikCPHAId3RTG8uYpFTUNqQC7/u95ZoH8=;
Received: from mail-pi2-f11.google.com ([74.125.227.203])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZCX-000000004Kz-1k6l
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:08:30 +0000
Received: by mail-pi2-f11.google.com with SMTP id
 41be03b00d2f7-ce17b134a03so366995a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890104; x=1797494904; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=;
 b=vYUEKa/tMc02TSNppShn0IpgJw7ebZaWJ7CycaJ4UI8bQOr/axwf4xQ2PLT9aJNgBY
 OadA1HPCwSKb/Ovh3qBeaazxgd18FzGIf13aZvinuT/DmPsVcDvY4zXXXBE5n34NzSzR
 1ARJNOwN/0MNzTLxKHP1vB44YA14b2B7GI60DQV/WINVk6+NY8SDem5uJTBJTKd9LhRf
 m8EPtPuyIhD9/3py4vvB45k1IzlXiEq2yhPJhiecYwNbJD2uZgqe0jO3I60ZZo/kF4/V
 FjdHVLX0+lrcfHsW4cfZEcWHmzt0G5uH1lEW7+JD6PThi3rhPYxl6BseLcdaBUmGeBLl
 0cNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890104; x=1797494904;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JKjxNwc4JA32Mbb3SEtl9aagusvyWh696rW9onQmpnQ=;
 b=DgJJK9eBzvBlsBNXdN+byjUzz8k7sCxXmpPyJ28PQgI2JedDNGUPU6aPvvNOiW0ipn
 TlBEfeKaEbin6kgkWmYca7xRjZtsMWgudxKAhupUCYfSwsnF52inQpxVw/r/4h9qW1vS
 if6ZzYQrGmXYDeNR261VxqQYbqe/MSFdhaMkfKEfL65DAUsYYTcJ4PMNxtl8Q5yUaxCd
 dod5mZxd3oZXlfSWBrQMiUmV2fsjqwL3q+8LeE9qE275r6Nkrytp/KDWFYfsyr6PX3Mt
 Iqy3mDfsS//yRWhK+LXgDC9VtWsHhl4RIzSflChX0ljqkhPXfQkQpxqGXJfPI4WkO+3Q
 c4rQ==
X-Gm-Message-State: AB4q+uFHHD04FhUcthM5sSN/Rq+982uKMcPChnEnWFZtVOvU7px675Qw
 3CPGH9a1Rc06+xhnFm0nF/ze0ZwkWBImearwMRCMg4wCd7zAuaO4VgJLfTfBa8SscV5Nfw==
X-Gm-Gg: AZFdTZcjA7W5j3wJK4c1UxhXNza5a7NEHbGjMMKDgtoaIMX3JkcrUNeX4/ZKTBVmVM1
 bUvhtwR/+22JeL/jp/nxb2lYffQCrh72Drx6NW+PpRri99RSjQCgX0ivxADLmJFbX9A6w32SUCc
 dglyZZYCi2NUf2yWNbQnWwfuKgf1CiKgt+oIl97bky5RrbqAcoZByZeqo2CzcBketw3CWspaE1Z
 2+TKzmSCpz8qOq5VrIRYFYvYAgcXzLKZvn+KEZbuBm4L8+AQ6sBHYVCgt4crUTDIUD711FjusMP
 LsC3iUo4hKu4+1nwI10ZJWc0pKn911Gae7H2vsoG2nNYNOX7ZWXVjRdelMblDsmBCQ1DzyTAO+8
 jx0Ni7l2pI1wWMDanLmYFSq7FpZ1XR0iF//IwLBfKD/oFcFiFvQX1tSy7vUv0OkTpFJtyzFB0PP
 z7C+4CoHoNqho8pSPmlwhoXKpc9v0YTw1v2yzibp/pCkekAUTWFh2ABlgQwbVjdVMp13x2151E7
 a0ydcg7zKi7JRjfd+0tZa47CmPHaCUYLs1Ayo73FRJpioYb8PSu4BGIx2roqVK0kd5/74NBNjc1
 fr6UGURk+7D5cL6oLfAbsv4uOm2uy4aQO99swq3mzw==
X-Received: by 2002:a05:6a00:2906:b0:8e1:77d0:a674 with SMTP id
 d2e1a72fcca58-8e4ff9d018bmr6184303b3a.32.1796890103631; 
 Thu, 10 Dec 2026 00:08:23 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:08:23 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 08:08:17 +0000
Message-Id: <20261210080820.538533-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbZCX-000000004Kz-1k6l
Subject: [f2fs-dev] [PATCH 0/3] f2fs: don't drop errors on the namei error
 paths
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three error paths in fs/f2fs/namei.c lose the failure of the operation they
depend on, all of them while a name is being created or removed:

  1/3 f2fs_unlink() returns 0 when f2fs_find_entry() finds nothing,
      because @err is still the result of f2fs_dquot_initialize().  That 0
      cannot be told apart from a successful removal, so return -ENOENT and
      let the rollback path below distinguish the two cases.

  2/3 f2fs_symlink() discards the return value of that rollback.  When the
      rollback fails (cp_error, quota, orphan slots), the entry may stay
      behind pointing at an inode with no symlink body; the caller is not
      told about the leftover.

  3/3 f2fs_unlink() drops the result of the sync it issues on a dirsync
      mount.  The error cannot be returned from ->unlink() at that point
      (the entry is gone and vfs_unlink() would skip the dcache and mount
      cleanup), so the patch reports it instead of dropping it.

What was actually observed on 7.2.4:

  - 2/3, with FAULT_PAGE_GET and FAULT_ORPHAN set so that page_symlink()
    fails with -ENOMEM and f2fs_acquire_orphan_inode() fails with
    -ENOSPC: symlink(2) failed, the entry was still present after a
    remount, and readlink(2) on it failed.

  - 3/3, with fail_make_request failing the writes: the sync call returned
    -EIO and unlink(2) returned 0.

Whether a power cut after such a failure brings the entry back, and
whether the leftover in 2/3 survives other sequences, was not tested and
is not claimed here.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (3):
  f2fs: return an error when the entry to unlink is not found
  f2fs: don't hide a failed symlink rollback
  f2fs: report a failed sync in f2fs_unlink()

 fs/f2fs/namei.c | 38 +++++++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
