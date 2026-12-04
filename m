Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69125606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fQbWPji9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k1E+Fbqr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZubXo0sN;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPz03Iyy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=hXrntgfX2+rmQccbw+JETms9QqDyfLYqeISl831Rupk=; b=fQbWPji9FlkintpEINmRppKe0O
	QgILWmtj0/DOtKJA4yePqhtYFAPvAskjTkVNiyv2KK+VQwZTJRY2bsAM3dZ+lCTs27J/UEyOX1lH5
	cgKOWv3f6zpvuPuTJwHPpii5Dv1yR5w/L8Hj1VrvaLl3gWtz5yhQWJXLKbzFLMbLBKDY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZR3j-000000000go-0F7W;
	Fri, 04 Dec 2026 11:02:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZR3i-000000000gi-2GU2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 11:02:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=; b=k1E+FbqrT03wDHjvudiOM0nj+7
 OA9X+2OORvCgtoxCK1BppT4sdT9NkdAlYoOzAEmDA4UmXoPywW0zxJJ7bXa+tlWf3nIg03lY7kICM
 tcuAwAFV4AWIb+tMuw7UkLAGXcPJvBqIgluBTIdN1WcIiiXclP3BBme4KdfbrCM9ChmI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=; b=ZubXo0sNnB8RO3ICRBtadC9Lvw
 xCKcQ48Q0LBmCdU43Q3CowfgfW7DMxVOHm50oht6uBKmIo6g8EMu7vPOyMEQfZAUDvtLp4YK+sqss
 eVB48ugQ21rcOMTa8pLyPQSt72mkRd50gTtxswRknEgDoD89mIDO/igLRZi35xYyBpy8=;
Received: from mail-oa2-f9.google.com ([74.125.231.73])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZR3h-000000005Et-074l
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 11:02:34 +0000
Received: by mail-oa2-f9.google.com with SMTP id
 586e51a60fabf-4a9971eefa8so269771fac.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 03:02:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382147; cv=none;
 d=google.com; s=arc-20260327;
 b=LnA8sHG2flupF8bXtY1X9uJMl/6Mcvm0H247cC2J1Zq9A+m/RRoV3EJog2+m5D/zIn
 ICbfG8wBvVyHG1ivqWe1QjSy0LKjYdO28carx9tRCr1+sdXEHx7l3gjnKoiM6W6fjSrB
 BB9wLbbCrP8W+tOlEA90kYbFVit2g+J9gw8dJgx2ss+xiV3UzbHR3sc8AkoDEjPYyiAt
 G07RwdMiZaobDahs4a+Uwx9gdQq2hpEnQbrcMiAEr0CbQ0Ks2W5OJYp7Ggxrp6wHhrOI
 b1c2s1j3sADl8y9xFAr6lhP/oCYlusmEJElaq5Yvo6l9ZwittOWQ64did29sINvd0/65
 sqiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
 fh=fyHBiWZMtBqa0r90HDHHD1GHMGSu6JtW3vkLq8dqQGQ=;
 b=pnaeuIUryPjKYJP3g4hYBHCi19THGaQi59hlj/X+sgS+XQ6weV/OovKgG7asdgFG+o
 PV6PoR/A0FhWmKvGrgzFvMmScMUOI0wDjkx4Wr5mxOg9WTKFvQyRFxWR2i4YaZYeDD+w
 Kf7GhCvMVuJRhFVkQgs4Qj/chj2He6WGKc+H02mAz9DPMSkQnuPSK8NXh8yGF+BgjTqc
 x1AJCzWOwOoKOrnetq3qa2yziCwdMkebnRvVMtaA/aUP0DmsQ0fIgLGahYXlunylADvr
 cWQmuu/DD3XzjDs5mzwxZ7n5VDw7mxk867gTO/l2r5+a7HOf2Ycpq86LRSCkWTJeRuO2
 R3pw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796382147; x=1796986947; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
 b=NPz03IyyZR1iPyHjh6yVsCR5JlCPMeoQ1gH0OqmVjDfV+QsTdhwikywMGMonA8oS8x
 q61Wg6a3n0BTsJED7wmt76n2CFcnYpOdJRkN9rkThZkx+sdWComWn7PcnNISsAtAxCGt
 Kn0hElWsepm8HnwvKExap5PGpRYKu2nkkEKzHXH9a+lXqIkwEYVovMo5oT/ViFR+TIgo
 ba6m9v7ob30FD55T4R1HnaL0wP7QhspLyfZ1sFAOX5qDhX1DghAkWMqx9N0PUxB170wO
 jI1Wk6Lr8gVUur2ejYfsx35d1AGf2xd0/aO/5oPaKGgNyjtPMXkfLvSdQ0w6f/LDIP07
 z2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796382147; x=1796986947;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
 b=CRbfHKA2G8pZjfGr12YG9pA1AqKPKZWRteAYuM+z+en1MruPPeMLWSjMFYl18CKybi
 39AA0YzLvVkXLicI80Kn/hHo0uk86qtJ5QY6pS/Ex+T2IJrD7qlOwBvs+jVc3ONXaPBg
 Ic5znXPVG2YsxRPjeuPPnoEVjWw+VZw5Wv8LCsLyaS3W0iPEhGIopg2xif6xvHDQ6JyW
 yqFZmEIJ8lVjvphSiuPiD8oQqZgVlLPgjsmqtslpzkR2otVOmyhYKztOfzMojvME4sxc
 xcePSCLqBU7PvCqQxkDslqQkgL/tEj5rGSvbN++69ABNbma6SbcnW13oBBUF8zZcnAw5
 hMbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGmtfHNykVOgzHTLucIixQQNt5Kcb3ELasKDuWwF+ypflCfVKljORUSwOPOjRS3IOt3BHgVvDNraxZh2FYb2CX0@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+yfNaJxydHXesIsyY7XnvRx1gKTMAgu30miMswRiCpMSd8avaW
 ohjkapOGtkFqu2vh1FtVB+3A0phTm4WDOXOohdTWN7wTy9jyJZ2zbL+DZZX1n5B+48DHumU4bMy
 AdQ+nfh6cO6JB2WWhIQ7etjKasoxXb88=
X-Gm-Gg: AZFdTZeTmtealllej06so+84Ya2LAb4Y9aOf5fv8Mg/KNnntYiuj0/PCfTcm3zSVAiN
 9fe9vIKqwoI0jduzed9bVT7lbplHWlws0XUsFhyCwjlf4DTgaznoez1Ok+4/te9IHZbXnJD+kDe
 wLmUK65YfLUdxJVEz0qX6onGlVtsZn0n+TR2rdhgfqZ4gqEA7/xg6V9H5vw5Ps7h4mKN3afFIWG
 qf2BdWlG7gLW/XiHrh6V2WvvrlKHsX10A2aulc5261UAJkkHq5Y+uCnE61fzq5Cp8Wf8d2bTLgc
 7zJwdUzWKHiGacYkyD10fS/39dQxhDJwU32yyQCqU1Cn8IaMj+nNUt+E5rJkmZJl3782h6SRWtc
 83bBKbPJ2SHDJfuszrhzQFtJhBYaLiZZsOdYm57iBx9E4ERVp3re/eINVgAdv2AtyyVkJeZvYAt
 EADtidxAzAHYnIfWZsJuYsUZIcAgOYIyR7su0FVW7XFXUTqL7jtmCPww==
X-Received: by 2002:a05:6820:a703:20b0:71b:69a:cf80 with SMTP id
 006d021491bc7-71bf20aa607mr886445eaf.74.1796382147191; Fri, 04 Dec 2026
 03:02:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120110213.68391-1-dennylin0707@gmail.com>
In-Reply-To: <20261120110213.68391-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:02:16 -0800
X-Gm-Features: Aa3M54oyWz1r2wBF3smwnxmYAAoGUHVvOZfmSuTuCD8gxLS0QkRC0WxTL8SnVAw
Message-ID: <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZR3h-000000005Et-074l
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: read atomic replacements through
 the COW inode
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 3:02 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Starting an atomic replacement drops the page cache and resets i_size,
> but keeps the original block mappings so the operation can be aborted.
> After a sparse write extends the replacement, buffered reads still use
> those original mappings for the skipped range and cache the old data.
> Commit removes the old gap mappings, but the cached data remains visible
> even after reopening the file. A subsequent partial write to the gap can
> write those stale bytes back to disk.

Chao, gentle ping. This is in the same atomic replace area as the fixes
you posted on 12/01, and it still applies to dev-test. Could you take
a look?

Thanks,
Hungyu


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
