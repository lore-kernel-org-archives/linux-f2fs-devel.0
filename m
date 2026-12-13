Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3979E606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 04:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q/dsnASc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VQhpiJSa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Op3jZtAX;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTUqSvsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:To:From:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=QEgPyzkkdEodAPBcMaPfQq9wqmEqxUW16NCbpiMmGDE=; b=Q/dsnAScPdHXxHXXTu51Gs3a6K
	lf4f5gLAYmbnIqFpUnXvW/uviMNu2WRYinqMIanB+VWgKAxH+oVLCifpvqREFSsQaU4DGLOm774W/
	fTiGT6BaxlDp4x45I6e9rNPR6Ifvixnc6BftmQoAMx9PWejtuq3R2q8Dl+hxjDQBDj1o=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcaz5-000000005FB-415k;
	Sun, 13 Dec 2026 04:14:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xcaz4-000000005Es-0dgG
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 04:14:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=MIME-Version:Content-Transfer-Encoding:Content-Type
 :References:In-Reply-To:Subject:Cc:To:From:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=; b=VQhpiJSakBNBmt2kNK81oV9EIZ
 fqikI0ETiju2Y0ajxA+E1bUjoGSSHlY4DI/uhIE2KZ5wxcSunoyHdllnsbz7OLvFYHSOKIVzLNbX1
 WTJ1FQnfTfkIc9FeQ8FElO0i0NA8oj7pW+tnMqePiTAJoD8aR5jyUivzRYbh2i0TNANo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Subject:Cc:To:From:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=; b=Op3jZtAXxQSIj2ibFuR+qAMCxT
 oTdaw5QFTdpXGrQjrUMw5DuJ7T/PLNw7LHWyqsVt1HDpBXr9EqYfVCOeUGPh2TYuwNyleJI3TAqzW
 MIYfT15bJDGEVBgdnVeni7pFN1yb6PCK9gDqtbO+QscYAanyCLdZo7XqQnm26wL7s65A=;
Received: from mail-pj2-f0.google.com ([74.125.227.128])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcaz3-000000005xi-1H94
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 04:14:49 +0000
Received: by mail-pj2-f0.google.com with SMTP id
 98e67ed59e1d1-3b5aabaaf5cso745372a91.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 20:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797135283; x=1797740083; darn=lists.sourceforge.net;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=;
 b=OTUqSvsEIveYl6BlWNafx+QtDFsHDIlbKMQflKbfzLz82PaTGxsC6MOM/AUPv1gk0a
 orfgBjvzxv137mp8onLDmgzHPMXjzL2cuIrq+yU2E/EruouolbKkCwG04qV5I+7ZSM1u
 BI8KVEYX8InRaTQilhHAJaNk1eRGUdAB2hbWsZGtPfa2oAR6TJhhx/RJWxxCn11qlEAK
 +8KO4ADbfMbuYy4vnUZL3MFED5WDXXKA2vAnQRsxlD5ZoYi/PKoSqAag/c3bwWXenDdt
 58ZWtyZuiTxjGCyOm90Rwuht5Hv351fCy7IRYrkk+av5UnKtpFzoK4fMJbz2vzpC+bTt
 m8og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797135283; x=1797740083;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=;
 b=vmHHosEOj0Z4PYrwN1ywaDvTITwCnS7Wc36OaRHeRLB1bruNhJe2RS/n9kbjrmtMYE
 p2+rpMYMDe37sI039v/PbtIFqFhr+KOS8goIi0cSEuZo5m+6/tMe9fU4S6s4GcLaCNRz
 hZaH/5D6iz65Ssj9dHe16b1tKAxSpp6kg/p2IaDYa3jDVhLEo0zHebyt757yrK/We0BA
 w9lyJNexH722XdavDQBIYaxejOMnlPQ3n5CG8c0PywCJxuhooFJhR5kzwnt/6jzl+DPH
 ejN6nQyHfOjvYAMlN92HF5Qss0btiSkmGbty6imM+OMiuBjENioHlXmrxIl+BQYVnVpo
 PkCw==
X-Gm-Message-State: AB4q+uHYk2wv6l2ftTRVxf11F9VW6lgcK6EjN3DBRv//y8zL+MPOejcs
 lFH4k9/SzRH+W0QWNk2rekm8pC1c7371z9ndNF+YA92MYQn3YokK5Tu5rPNsCeGodWU=
X-Gm-Gg: AZFdTZcl+AdE8S+kQ1sNHHbk8JO1w/cbIqg+GdYcHQAvLYxaLqbR5QIEJ/0OiWzIqcs
 D81afWCGPNTR7MrvteuOpzqVnp2n2MJ0w0n5R6LRnYnKTzKl4y6jCbseVvf/gJ7kGu8bPH+rBNU
 qaiINWOEleDQSHokT+bK/KRjeTDtKlKgJCmUicgfbxNmbMBp8iMgG3k0DtQlUB1l494yW0ri9p1
 uhlC5GVGSsRXyCLucImRcu5rx3g6g0rueSKm3DOOBE2bsCFpVnchsYsxDYcffixpuizjUc8TwUO
 AjSnMNPhgUr2GKditlYP4fVsz05X2Vt0IZ063Kj3VIh2o1FeoufsEmkDAOPcZBgKUwSskwL5W1v
 phr97sE+EI8YP/HgzLnDgzW7n+p2kleXuF6P/ckfqe2U7sm0bVMzdVXpuxU9VBM0IUHKVgcN/vm
 xTIOyuCeoc1nEFYPfHYpT2O0C0fcIpDVtNh7S30p/XAp0SplTl96LCjzxTBaYnx/yCKjeeC0Ve7
 HdBFXQhJcUNRQihv27DqgVgZNgFhzwc5ftYUi+bLm+n35S2isBhZTME5xk0KKClR+SK7ze1OnKc
X-Received: by 2002:a17:90b:3ece:b0:3ac:af8b:6f3 with SMTP id
 98e67ed59e1d1-3b8e0714c2fmr2315537a91.52.1797135283552; 
 Sat, 12 Dec 2026 20:14:43 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf53dba0sm10416813a91.16.2026.12.12.20.14.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 20:14:43 -0800 (PST)
Message-ID: <6b1e1bb3.df65e2c5.2c4b73.cd7f@mx.google.com>
Date: Sat, 12 Dec 2026 20:14:43 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
In-Reply-To: <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
References: <20261211124813.719943-2-yifeichu24@gmail.com>
 <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xcaz3-000000005xi-1H94
Subject: Re: [f2fs-dev] [PATCH v2 1/2] f2fs: return an error when the entry
 to unlink is not found
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chao,

Thanks for the review, and sorry for the slow turn-around.

On 1/2 ("return an error when the entry to unlink is not found"): you are
right.  The entry is the one f2fs_symlink() has just added with
f2fs_add_link(), using the same dentry->d_name, so __do_unlink() should
always find it.  A miss would mean the directory block could not be read
back or the directory is corrupted, which is not a normal path.  I have
dropped that patch.

On 2/2 ("don't hide a failed symlink rollback"): I rebased onto the dev
branch.  The rollback is already restructured there -- f2fs_symlink()
calls __do_unlink() from the unlink_free_inode label, checks the return
value, and keeps the broken symlink on failure:

	unlink_free_inode:
		ret = __do_unlink(dir, inode, &dentry->d_name);
		if (ret) {
			/* Give up and leave a broken symlink. */
			d_instantiate_new(dentry, inode);
			goto out;
		}

So the d_drop() part of my patch does not apply, and I am not trying to
change the "leave a broken symlink" behaviour -- it looks deliberate and
keeps the dentry consistent.

The only thing I still see is that the failure is silent: the branch logs
nothing, so a rollback that fails with -EIO (cp_error) or -ENOSPC (no
orphan inode slot) leaves no trace.  The rebased version is therefore a
single patch that only adds an f2fs_warn() with the error there, no
behaviour change.  I have just sent it as [PATCH v3] in this thread.

If you think even the warning is not worth it, I will drop the series
entirely -- I would rather not add churn for a log line.

Thanks,
Yifei


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
