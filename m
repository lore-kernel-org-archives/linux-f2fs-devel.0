Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CB7606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=maJuWizz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jTx0HfKX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WWZs+c38;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE1TFjDi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=qiFed+i2v4W4BlUeJPFh+44nEUm/dnp3yEh6Zv9g/uE=; b=maJuWizzp0MyyueZ2U7QbWa6B0
	EdsUd1HjkZLwELKIl5Ffvxc4KjVkl0HQ7d/Cnk2LmxVG3dEZxaeG4QIbuadkWbjWYpNIkSyaV9Vt/
	b5HUeWkjREH8gC6HGSyzLTKInKWVDW3u8X1WTQHbia5pLs7r6KqTlUcTUDUeBh1scZUc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xie4c-000000004IC-2ifh;
	Tue, 29 Dec 2026 20:45:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xie4L-000000004Hw-2BoU
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 20:45:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=; b=jTx0HfKXC7OiP6pThFyMjGvpoL
 UhyXEyOWq348vX+iKTZUCtJG4rDPNZqwEHg/zNPiDbcIssDJ42PN3+MxkiVYkX98sdCHonbFWkWEf
 Gs0/00boLn7n6n5xqixhWnwRlpgG6h5OTmaJk3hVgxmnuLE/EWQj/+3AEh4Ag4EkKAl8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=; b=WWZs+c38rXNyLC+/Xn3cAGG612
 t+CR1nRIVNJGPJTvNqGy/DkGb1m3WGaM7TXi7d/TUMpcYr7+VKuc8ZgrZYWQ9RY3PWiTwu5S3maqE
 mYhJNw1RhlpSnk7ShF23M9X7mJFCdqEE/pVCN3QFIIhKFOfXKHi0sjpv9Kiw2pqyZyTc=;
Received: from mail-lf1-f42.google.com ([209.85.167.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xie4K-000000004as-3dt2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 20:45:17 +0000
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5c5aa85545eso4436072e87.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 12:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798577110; cv=none;
 d=google.com; s=arc-20260327;
 b=CHE36ujPn2rhHky3J3ICYuwzlNsVprPLdyNFfNVVy3L6jNnKJ9foFH5jitsio3o1mY
 fI9HJszMHsyGkRIz2ZRX3UOgz0be1uIAGAoTBofjU+o0kpG3jJ2e5vjmu/zufJKadDUI
 OvUBxH17W7jhBIpa3g4vI4lXScEeH46Co9Etqx6SJ+LW+p0C3WfavxVtwTYFXyVm38Xn
 hPZykWESNYeI1cprW7ZkC1qmpmm+hFOIjDphyRDbdsWLl8P1E5yCG3Uk0YDGqUHvlrsV
 vRbGAfW4s7joOnH3Mdt/FkADBUqi/fN0ePcCogacRTOQwCN0JAbKzTc6KHDRuTtq8KPY
 3JSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
 fh=qbeDYe39zIeqJyIUiQImvgE3NahBQJiPvUCcj8eTaHs=;
 b=D5z/BVc2l/anUKFlDp2hpTR5ADqawmYunAR03qr/5O1vdxqOKANm7Z3a4HQ3VQeRlk
 4prek5xsi7KJOaDAKFmkrt9CZt85Tc6rZvu/SXL2cd7ZO3jDM2hqYaP25JsI/JT2o5Tp
 cfKeau4m4oQ9Y8Mox/wj9Pq9NklHH1WXodNxVunyEYdQYPKxZclLO8W3SrtBeq5QJcwK
 n/yfxKy829MzccsGz5xAmh5HjwYaJVI9P6EehZ8XsljNBvhGSsgu/j5W+kYfx8SmmHp2
 hF+41BL0d68kmfbl9c4yiYA3e0MmYDrGmT1xEK8crqQdfSQqf8IT6UvdxoX1rUN+O2fM
 amXw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798577110; x=1799181910; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
 b=IE1TFjDiB+yZgZv8KqcLFlPqUzJk4x864nr++j2Xf0OubfonVcvxRiCBkLrmwXsQ63
 Pek9CdM3Y7lTVQYBAvPGhmHt2YvweW3RjZtF+DOTjKQIvd9M86fgsJC9TAFX+cUjj/g3
 sG7NRimniG+9P1srRlZlUjY9HqFebqh3a58i6W1K8ZF9liEV0PE0WJvp1D/ctWiNDv3Z
 8ZORMXAYczF0RQna9OjA80Ih6jgfqH/F/wu3XbiyyZ/WDZaNhid/8lhB0jeSvElleZwu
 gwxqPH8xi72JTpoqabt/KtXGad2JXMxt9Q7jCywUler9cFzJDYt/Yn0qZBd/kWPPoToT
 ACmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798577110; x=1799181910;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
 b=YGvuoJWWc2MtuaH1MUhIO0DDfj0FsLQZ4FAolsuaNSGyfxk1213tz6VjFrzi+fyKe0
 DXmgjTb2foOcTlz4KUddCUPlIqCYehxDyHoBlLipatEDOUxjU3//KUOM7GTKds5fJZmx
 Kt7TKqrOzq9qPfvTg3Q+TVZu/5I2aiDSvq0y7GHU71WFwn0uJGPTtb2Wf1JqDfY8Gte6
 YmlxutLO+dBV8GJgwMvdTZhOToUaiW36lFii+ycoKy3iZmjWhyaUy1vClI4yGLCIcl8P
 5KrjPIBN7i6hH3t4P/l1DOyan5XHn9kuZyYjhJtM5S9wkiahp7CL0Rfe2XFtHW42r8D+
 5G4A==
X-Forwarded-Encrypted: i=1;
 AL+hErE5iSNaASEhSehrQuTnTqveWXptK67sjh8AjFxJdEhMTOEAmzzvn92wsXhCPkyAMaeUTMrM7lM3RWWa/kAzrNUV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFDHP889q3MqFdVtj/C3s3WAk3PbwAfzWsD1TdvjH4U+fB7NAFB
 u2NWJ6oF8JnqrN8Np/JkInUZJ2nQVzx7Npo4VSKQ+K2AJvF4XyPN6MOEeFW/PS1kVhGb5Xp8+Qs
 mNpDzTbkmRrTzb+djPtpZY9X6YdowzI4=
X-Gm-Gg: AZFdTZddTlmReNK8R00dTPE/0WvEGCXS9x7nxsHwi+ahUFD+yKFd0DwVxkISwW8hWeb
 fPzxdQNjfV4t0BK7AM7DR6RMyav17++aZvqhkqJoPL1nB7IMJ/54LMWiSsRGGNQGnAvxTemNCWC
 JN0vTj1Xt62rmNHaE0fRJ2egmEfJwN6Tbq7Y19ASHuTR+sCP+tE550IvF/Mb8WMZs9d+T9u0kbi
 hqJHi/Au3FD76bvWg8aPiMGDiiMZ2HUvJmXNw+O6XYrz2VwvJ/1JK/Mtjx/hKXyhOIZX+7aJVCY
 rNWkcNvodWZUrLihbYK4tuNM+wUQkjkfTurFmspbfT8k458xs1nThbxdTqb+aF6t1Y6+oFYCdHC
 QCtSPHZl9qmTyuroCyazedoClBBgK4MqlJfKG70b8h/Fj/bpWMx6tYd1UI16X9DaL5fZIpCQ1ce
 kRJejxobenbKm3sITm21WOC8h4gHlRN6UoJroKeE5/Oc28Czo=
X-Received: by 2002:a05:6512:3b8e:b0:5c5:d202:c2ec with SMTP id
 2adb3069b0e04-5c5d202c54emr3507393e87.9.1798577109822; Tue, 29 Dec 2026
 12:45:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120110213.68391-1-dennylin0707@gmail.com>
 <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
In-Reply-To: <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
From: Daeho Jeong <daeho43@gmail.com>
Date: Tue, 29 Dec 2026 12:44:57 -0800
X-Gm-Features: Aa3M54oeawJ4PRtEwnwiUz_ZewIlHTAk0YAizjrC1n2oSSL_oVR9kSLorGdp0t8
Message-ID: <CACOAw_xFjVPztPFXfWRYBGujfNXG1KPE81eqxQN-g8qgNVr-cg@mail.gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xie4K-000000004as-3dt2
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
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, daehojeong@google.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAzOjAz4oCvQU0gSHVuZ3l1IExpbiA8ZGVubnlsaW4wNzA3
QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBGcmksIE5vdiAyMCwgMjAyNiBhdCAzOjAyIEFNIEh1
bmd5dSBMaW4gPGRlbm55bGluMDcwN0BnbWFpbC5jb20+IHdyb3RlOgo+ID4gU3RhcnRpbmcgYW4g
YXRvbWljIHJlcGxhY2VtZW50IGRyb3BzIHRoZSBwYWdlIGNhY2hlIGFuZCByZXNldHMgaV9zaXpl
LAo+ID4gYnV0IGtlZXBzIHRoZSBvcmlnaW5hbCBibG9jayBtYXBwaW5ncyBzbyB0aGUgb3BlcmF0
aW9uIGNhbiBiZSBhYm9ydGVkLgo+ID4gQWZ0ZXIgYSBzcGFyc2Ugd3JpdGUgZXh0ZW5kcyB0aGUg
cmVwbGFjZW1lbnQsIGJ1ZmZlcmVkIHJlYWRzIHN0aWxsIHVzZQo+ID4gdGhvc2Ugb3JpZ2luYWwg
bWFwcGluZ3MgZm9yIHRoZSBza2lwcGVkIHJhbmdlIGFuZCBjYWNoZSB0aGUgb2xkIGRhdGEuCj4g
PiBDb21taXQgcmVtb3ZlcyB0aGUgb2xkIGdhcCBtYXBwaW5ncywgYnV0IHRoZSBjYWNoZWQgZGF0
YSByZW1haW5zIHZpc2libGUKPiA+IGV2ZW4gYWZ0ZXIgcmVvcGVuaW5nIHRoZSBmaWxlLiBBIHN1
YnNlcXVlbnQgcGFydGlhbCB3cml0ZSB0byB0aGUgZ2FwIGNhbgo+ID4gd3JpdGUgdGhvc2Ugc3Rh
bGUgYnl0ZXMgYmFjayB0byBkaXNrLgo+Cj4gQ2hhbywgZ2VudGxlIHBpbmcuIFRoaXMgaXMgaW4g
dGhlIHNhbWUgYXRvbWljIHJlcGxhY2UgYXJlYSBhcyB0aGUgZml4ZXMKPiB5b3UgcG9zdGVkIG9u
IDEyLzAxLCBhbmQgaXQgc3RpbGwgYXBwbGllcyB0byBkZXYtdGVzdC4gQ291bGQgeW91IHRha2UK
PiBhIGxvb2s/Cj4KPiBUaGFua3MsCj4gSHVuZ3l1Cj4KCkhpIEh1bmd5dSwKClRoZSBmaXggbG9v
a3MgZ29vZCB0byBtZSBvbiB0aGUgZGV2IHRyZWUuCgpPbmUgY29uY2VybiBhYm91dCBzdGFibGUu
IFRoaXMgcmVsaWVzIG9uIGYyZnNfYWJvcnRfYXRvbWljX3dyaXRlKCkgcnVubmluZwp1bmRlciB0
aGUgaW52YWxpZGF0ZSBsb2NrLCB3aGljaCBvbmx5IGNhbWUgd2l0aCAiZjJmczogc3VwcG9ydCBz
dWJwYWdlCmJsb2NrcyBpbiBhdG9taWMgd3JpdGVzIi4gV2l0aG91dCB0aGF0IGxvY2s6CgotIEEg
cmVhZCByYWNpbmcgd2l0aCBhbiBhYm9ydCBjYW4gbWFwIHRoZSBDT1cgYmxvY2tzIGFuZCBicmlu
ZyB0aGUgYWJvcnRlZAogIGRhdGEgYmFjayBpbnRvIHRoZSBwYWdlIGNhY2hlIGFmdGVyIHRydW5j
YXRlX2lub2RlX3BhZ2VzKCkuCi0gQWZ0ZXIgYSBzdWNjZXNzZnVsIGNvbW1pdCwgZjJmc19hYm9y
dF9hdG9taWNfd3JpdGUoKSBjbGVhcnMKICBGSV9BVE9NSUNfQ09NTUlUVEVEIGJlZm9yZSBGSV9B
VE9NSUNfUkVQTEFDRS4gQSByZWFkIGluIGJldHdlZW4gbWFwcyB0aGUKICBlbXB0aWVkIENPVyBp
bm9kZSBhbmQgY2FjaGVzIHplcm9lcyBmb3IgY29tbWl0dGVkIGJsb2Nrcy4KCkNvdWxkIHlvdSBu
b3RlIGluIHRoZSBjaGFuZ2Vsb2cgdGhhdCBhIGJhY2twb3J0IGFsc28gbmVlZHMgdGhlIGludmFs
aWRhdGUKbG9jayBpbiB0aGUgYWJvcnQgcGF0aCwgYXMgaW4geW91ciB2MT8KClJldmlld2VkLWJ5
OiBEYWVobyBKZW9uZyA8ZGFlaG9qZW9uZ0Bnb29nbGUuY29tPgoKPgo+IF9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gTGludXgtZjJmcy1kZXZlbCBtYWls
aW5nIGxpc3QKPiBMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldAo+IGh0dHBz
Oi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1m
MmZzLWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdl
Lm5ldApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1m
MmZzLWRldmVsCg==
