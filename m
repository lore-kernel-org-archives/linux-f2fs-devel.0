Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A117D606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CE/OrPik;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=McBhO/dd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TQK6/Ulc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avTHsoMz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Date:Message-Id:MIME-Version:Sender:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rcpyHXgW1C4wMmjg0jpGhCb+1b3yz920Swdm7ACszG0=; b=CE/OrPiksGrqjmH29fT15DD5QS
	6172nOi+VMTKoFHSWn8oM83mpEuSA7f+R8pL0SFo5kEkx57kp3ZgCbrnKCoWOOaFb341U++LL3hGc
	7bHmIXRh7teUyFgpKOmRwPQUgmYXSCsSpEdb1KdrxB2czXDGYZtLEEfIJS6uEQI5QJP8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcUM8-000000004oh-16Mi;
	Sat, 12 Dec 2026 21:10:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <patchwork-bot+f2fs@kernel.org>)
 id 1xcUM7-000000004ob-1hEt
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:10:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=To:Date:Message-Id:From:Subject:
 Content-Transfer-Encoding:MIME-Version:Content-Type:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=W95fjvwAEO+wUJMlyzxL2sYpmnBZjKpooBpCAW4HQ8I=; b=M
 cBhO/ddMh6UeQYxVoyn7+FnqroSq1fbdPzxFOOpgKFR7VVHwODiudtaIAkM2RM/PC3kWbpuFSGGmG
 NsmPOsz/ccKHYJTdRBJwwOLERDzYuzlRpXFYPwPJtSbM3WdUUo5fMR8hTJgiR95RAOPs64DG9I+ju
 V2TDsyzJwchJag7w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=To:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
 Content-Type:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W95fjvwAEO+wUJMlyzxL2sYpmnBZjKpooBpCAW4HQ8I=; b=TQK6/UlcybMMt4mvmSHU1+S1Mz
 k2ixGsUiINbYaAm5kiPZ7Es5ottBcp4xC56qQ7QGKQNSRTYQC1NFT4ijE65ZeoyKXEcx8/dIzdKRS
 BVrzCmFMDmwwGVFBIYBmlR+rPQiRvaBQ/jxmV5RmFBrq4rTIx2M7oK9zI1Ask8DgSjgQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUM6-000000006lr-2se0
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:10:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1445E60DBB
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:10:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23151F00936
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797109804;
 bh=W95fjvwAEO+wUJMlyzxL2sYpmnBZjKpooBpCAW4HQ8I=;
 h=Subject:From:Date:To;
 b=avTHsoMzxn+67XPnBi3VWQGV1pIsHxfhUz18aKLiSHiN/XV/AwYsk+AJXC3kP7En8
 t01ryhlZAgh3mhsTrv9o6BtC9Vch1m9AilucXpG6S6QOObUSG+iNOpyExorAuDlz26
 l6rcy0kHFLrZypU80DgSuOu7XcnBGb8/Wr4n+ydpmlM7C/XBk+RGSGni5wxhuB+gOo
 d7uxQ1fNsHSqp/DNzOZcD1lsrCdIi3qPHqFj8PCkHu62WfQPRVvrhG7rjVEyOlt/AS
 4f+kFdt1ceqk/v3XPPhIHD6vNl1SZ+zQp+l8ErWTYLqL+/06pZO/Z7ShxP6HALwItH
 R5SRPJ1R4rbgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 992D13808236 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 21:10:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <179710980320.1488745.5514521258463955363.git-patchwork-summary@kernel.org>
Date: Sat, 12 Dec 2026 21:10:03 +0000
To: linux-f2fs-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcUM6-000000006lr-2se0
Subject: [f2fs-dev] Patchwork summary for: f2fs
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: patchwork-bot+f2fs--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: patchwork-bot+f2fs@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

The following patches were marked "accepted", because they were applied to
jaegeuk/f2fs.git (dev):

Patch: [f2fs-dev] f2fs: cache: mark cached block allocations as __GFP_RECLAIMABLE
  Submitter: Kelvin Zhang <zhangkelvin@google.com>
  Committer: Jaegeuk Kim <jaegeuk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1239113/
  Lore link: https://lore.kernel.org/r/20261210213219.489972-1-zhangkelvin@google.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
