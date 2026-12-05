Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCC5606A32C
	for <linux-f2fs-devel@archiver.kernel.org>; Sat,  5 Dec 2026 02:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ij6/iaoR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EVAFvfN2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HV6Ueb6E;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdw65FR2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Eq4xaSXmd+f+QpNxDcURix/+fSowYaV4nzm5hAVUo4Q=; b=Ij6/iaoRzor4zXXU39NqVL9+y4
	wxBBafuUZwDKQjwWrmVZFbycpZgpkqKlP4RqUuU8qsGwgm/gzi0QxtU/XPKGJNVBgtWVmxggOIg9A
	OxYEGbfFD1w8WK15AxJpAEYKwjVEWjwojCsTqetyS5J+1t40fWGq+uf/X5DGuagfpEYQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZfP3-000000000UW-1ldW;
	Sat, 05 Dec 2026 02:21:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZfP1-000000000UP-3cY0
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O8PanRVa+W4hTsW12bp7apow1znJK2Kspn8vouCieDI=; b=EVAFvfN2M2oTtfmYVyLlMQ/Yeo
 nNwqZxFeDt05K6DqWHijBMYJBAWILOQPZKPaQHXeSUrUm3l++eHFrXrwqwxk/SRShJcRxf+XUp/8g
 kmfoRdWx2Mxh+jcirEi4SDxeKyVsll1ZnmamQUwpMm7d3Ek3qH3acMEGC2tTtTVVuSm0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O8PanRVa+W4hTsW12bp7apow1znJK2Kspn8vouCieDI=; b=HV6Ueb6EKGJyGNZ9XBYV9Zx90w
 v9Kn+ODmzzY+4JrTvDmZyn5BxxE/3M2rXGOKC4RSZsmeLvsF7nZ5bpKKjijTta8Cfw5J1s6qAG1ir
 IlRVjFqZvjhLxE/uuzCbHA39zxtCe321bbT/lNY8hAx+n/cZsxy0q2IrzrC1WHEhGa84=;
Received: from mail-dy2-f2.google.com ([74.125.229.2])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZfP1-000000002wa-1o3G
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 02:21:31 +0000
Received: by mail-dy2-f2.google.com with SMTP id
 5a478bee46e88-327b1d5824fso1943881eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796437286; x=1797042086; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O8PanRVa+W4hTsW12bp7apow1znJK2Kspn8vouCieDI=;
 b=tdw65FR21eXWh2yT7kT+4cZCT6Dz0DUrDwJ2drGGaVkB/UaqT9ViKSEa9KjcG7F/vr
 ly1T6PXwkyISV+DPcwePcPMxhP+0mHHiJYttigyq24Kkv2mo/97HbYAyHHpNR+GtCG+s
 +t5qvPb380vPscE8Z8rWDqn80sXnJBwHdDHT/tWlxvlsAj0GlR72+9hCJghOTYM6/0sT
 mXapQugoN03BYzDjfvJmFM2WSql7QURAXkcnBpL+9j/K3cCa2c+Sh34DhEWcAUDSm3Td
 ugBTkAhT/2YP7w9eDnJzbr6EKOSPzhMOp8Xe9W519v+G1Y8GlSuTv4nF1h04jST0Mc7I
 ugyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796437286; x=1797042086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O8PanRVa+W4hTsW12bp7apow1znJK2Kspn8vouCieDI=;
 b=Ol/sTUWiwCMVd/rFXJzOp0NasZrUM+Ch72EsFSKJmX8wyiHZwQrOWZXO93eGp8DSkk
 FZCZbmbGLEDxItnZQlaK7zTGG99/KMDQn5/cjQLbgwtbv3JuKd7VMVT1WIfglrQe5OoL
 Qk8Jlbqab7ErN8FfZnApejy8IN1+98GVU9AHTtkcsKp86N6ClRC68TyQW1soKOkAFi1Y
 slkGrwUVN724FRIgNUISGflIKVhtN++P22EyIauASQkI76vZHdEvS5H5AjXjWhadGwhQ
 34znR/rFLQm6dqc2otshNxiAICIl71omRVrPgXp+GK1RZhlUC+mooLoHQyhIN112MSXQ
 ZV8w==
X-Forwarded-Encrypted: i=1;
 AL+hErFI0HEBf/6KeZ1WL+YJ205gIjmf3ZrRzSZc5eie5ryegkM86gqG7q0qD6I8WZLhPm7wUxN59sTvxjXAoT5FoBtp@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHkUmgNaJpS6uzYzVJ7ahWfAugSuVq7bG/ooB54LYffR0rha65L
 2zTtczHlxZY2gV5bsEDdgE3MToMaWrxxyqlowavqquMJf0MpNb5sDYzp
X-Gm-Gg: AZFdTZc3OiK9x3frqFO5OQuHTYtU57BjL2ql5/JkuEltFFKuG88lHTU9FP4ZA4fINBy
 /9sPxqMvJhHeFa056cVkkxS6zZ3tXwuX7gsirnpl73zbJ5WL7er995LPy4I977mKk3ul9gxOfHI
 myhaYX0iy3l1Cq5Zz9/N0AJA8IDaLd0BHWBQHiBqRkaeJhu1nVYC1HQejT/1mst9+0hDeFkEViK
 as2nitlj+daIH73x2BzAbhuUUyEeFXhkPZ68G+fvSsTRUFBfgV9LdbvldpSBAMHl07/3rBi2uoE
 dQUgWWjPqwj7ZaRsLXHNHDfe5/U4B1kirD0155I+UkCww5A+osv1RoHN0mNoguDveSAV8O1yKnJ
 8cMJXZ78EUNKolT/iPutvtqhW0CMHudMdN03JfDp/CyGavEtnjs5miPtcV4ujrtR8FoUKhlwcvq
 SEIOc/wOK3Ul/BxcuyFfqcfXASeAuJL3+YsW5dDItECEohIc9cedVHZdU8pB+tsBWA5bEHcbvy1
 RLzZU0yuHd82bfldvh28e/V039p3IGlaWPjdoRTryAX8g1aQb0nwu+uVQc/Voqe8yAU/JUdZt/K
 mcpRbNVWFMNfY7d2I6oKF1hxZCjKHpVcP22eVIcOXauii3PO3HL9+iwDRslv8m8lyk/z/Gy3DIU
 gm1NCIfSBQdmPRnOkCDEPKCetj1JXHvz30CMWvLkubQ==
X-Received: by 2002:a05:7301:10c7:b0:380:9c6f:ad0a with SMTP id
 5a478bee46e88-387521691dcmr5114283eec.10.1796437285664; 
 Fri, 04 Dec 2026 18:21:25 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm15373886eec.11.2026.12.04.18.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:21:25 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Sat,  5 Dec 2026 02:21:10 +0000
Message-ID: <20261205022111.49900-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205022111.49900-1-dennylin0707@gmail.com>
References: <20261205022111.49900-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xZfP1-000000002wa-1o3G
Subject: [f2fs-dev] [PATCH v2 1/2] f2fs: fix to avoid pinfile fragment on
 checkpoint=disable mode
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate() on pinfile allocates a whole section at a time, so on a
large section device the pinned log moves to the next segment in the
middle of the allocation. If checkpoint is disabled, need_new_seg()
picks an SSR segment at that point instead of the next segment of the
section, so that the rest of the blocks come from dirty segments. It
results in fragment blocks in pinfile, which violates the semantics of
pinfile introduced in commit f5a53edcf01e ("f2fs: support aligned
pinned file"), and fallocate() may also fail with -ENOSPC, as the pinned
log is closed once an SSR segment at the end of a section is used up.

mkfs.f2fs -f -s 4 /dev/vda
mount /dev/vda /mnt/f2fs
for ((i=0;i<32;i++)) do
  dd if=/dev/zero of=/mnt/f2fs/$i bs=1M count=1
done
sync
for ((i=0;i<32;i+=2)) do { rm /mnt/f2fs/$i; } done
sync
mount -o remount,checkpoint=disable:10% /mnt/f2fs
touch /mnt/f2fs/pinfile
f2fs_io pinfile set /mnt/f2fs/pinfile
f2fs_io fallocate 0 0 $((1024*1024*16)) /mnt/f2fs/pinfile
filefrag -v /mnt/f2fs/pinfile

Before, fallocate() fails with -ENOSPC after 2816 blocks and filefrag
shows 9 extents: the first segment of each new section and 256-block
pieces of dirty segments. After, it succeeds and the file is one extent
of 4096 blocks.

Let's always allocate a new segment in LFS manner for pinfile.

Fixes: e1175f022911 ("f2fs: fix to align to section for fallocate() on pinned file")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/f2fs/segment.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 84fa9b95de82..61be4dbf76db 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -3445,6 +3445,8 @@ static bool need_new_seg(struct f2fs_sb_info *sbi, int type)
 {
 	struct curseg_info *curseg = CURSEG_I(sbi, type);
 
+	if (type == CURSEG_COLD_DATA_PINNED)
+		return true;
 	if (!is_set_ckpt_flags(sbi, CP_CRC_RECOVERY_FLAG) &&
 	    curseg->seg_type == CURSEG_WARM_NODE)
 		return true;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
