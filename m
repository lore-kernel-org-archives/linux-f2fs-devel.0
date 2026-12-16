Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D623B606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TeCn0V9j;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iAbEx0vM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g9jKxPD4;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkmhYLfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Uc/wLuqVDw5phqWXlythFOgEnu+CSmPoMb33siAustY=; b=TeCn0V9jDZdVGNv3GQTnBRvDEJ
	JcS7ahSji9YT/jPxE0GcTU3K82m26SHXYWBGENmEFpcVDNq88EGVKMWMwAx1S/mvtF60+voFrc8kP
	7mRAgPNMgWDi0GzrsAsQkjaEBqGWgYy/0FJyuAY+fJqCinFX80O16iBViugScgLP8zkw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdlRL-0000000061x-40bS;
	Wed, 16 Dec 2026 09:36:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdlQu-0000000061c-0rlA
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 09:36:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FQv1fPGZsyK1ajywhUyeAtWGm8tBQzLIKRAeFuYf+zk=; b=iAbEx0vMRD4+FvLXQ0WHQ3sz1y
 N8+7OW3FOpYFXpzyjaTS+pNLjrXCv0RHjKCbFI3CrPjfjySv2YJn2gUdu1/UPsiy+1l65V7xwKpTj
 nac85COSF7+vlLm512TDG1jWZB3/XewRwyBCJi5JkDy/kcnLQU1uP2C0KmkmRY7WKY6o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FQv1fPGZsyK1ajywhUyeAtWGm8tBQzLIKRAeFuYf+zk=; b=g9jKxPD4FwEjFaIyTwsNf4X59F
 oA92C+3ONKKrh883RERowKwxmTATPLajNJwT11KuNkjwnE1Vnwl18Kk/U+s+YGqticdbODJbruseF
 CQ6c741ggEr01ndjqKGA6jQg1iBbtTaSXoV/Wd+yHZ0yWd1kJ3JWK0SjApX6wVvQ/vb0=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdlQt-000000001Dg-3Bua
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 09:36:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1E8D3626A3;
 Wed, 16 Dec 2026 09:36:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2A01F00936;
 Wed, 16 Dec 2026 09:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797413777;
 bh=FQv1fPGZsyK1ajywhUyeAtWGm8tBQzLIKRAeFuYf+zk=;
 h=From:To:Cc:Subject:Date;
 b=XkmhYLfWLa8xOzHWvZEB7qCnVhJn4kY3i2R6EjXBHGByxEdPg/vuhMVMeNiGwwXOp
 LwtbIWO2RIsbpJnnEHVoPB8/ONAWPH2UuJkPFWp5mCGXCwmZWPJnnoDJM37LzwM29/
 5FBpl2duONez4+dSV5Tn4G1e3luN8BIdarTmLKB1tI3kZ2oT3gCnvA78N3A3U08K7E
 +QL5QMUo9BA6PWMsFsWACsI/AB643XOEquO4cVo99dseLk2Ys70NODSgVn+/gYeJQw
 M8wz36N5zxmKwWoCMFZAxnzfH6vC9y0eeq4Er/zzvbuonKk3rqL+WwB3csQdTVkfMf
 JJzNH1r6Jsy9Q==
To: jaegeuk@kernel.org
Date: Wed, 16 Dec 2026 09:36:11 +0000
Message-ID: <20261216093611.3963702-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdlQt-000000001Dg-3Bua
Subject: [f2fs-dev] [PATCH] f2fs: fix to validate blkaddr in
 f2fs_write_compressed_pages()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: =?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgoKSW4gZjJmc193cml0ZV9jb21wcmVzc2Vk
X3BhZ2VzKCksIG9sZCBibG9jayBhZGRyZXNzZXMgcmVhZCBmcm9tIHRoZSBkbm9kZQphcmUgcGFz
c2VkIHRvIGYyZnNfaW52YWxpZGF0ZV9ibG9ja3MoKSBhbmQgZjJmc19vdXRwbGFjZV93cml0ZV9k
YXRhKCkKYWZ0ZXIgY2hlY2tpbmcgb25seSBfX2lzX3ZhbGlkX2RhdGFfYmxrYWRkcigpLCB3aGlj
aCBza2lwcyBOVUxMX0FERFIsCk5FV19BRERSLCBhbmQgQ09NUFJFU1NfQUREUiBidXQgZG9lcyBu
b3QgY2hlY2sgd2hldGhlciB0aGUgYWRkcmVzcyBsaWVzCndpdGhpbiB0aGUgbWFpbiBhcmVhLgoK
T24gYSBjcmFmdGVkIGltYWdlIHdoZXJlIGEgY29tcHJlc3NlZCBjbHVzdGVyIHNsb3QgaG9sZHMg
YW4gb3V0LW9mLXJhbmdlCmJsb2NrIGFkZHJlc3MsIEdFVF9TRUdOTygpIGluZGV4ZXMgU0lUX0ko
c2JpKS0+c2VudHJpZXNbXSBhbmQgc2VnbWVudApiaXRtYXBzIG91dCBvZiBib3VuZHMgaW4gdXBk
YXRlX3NlZ21lbnRfbXRpbWUoKSBhbmQgdXBkYXRlX3NpdF9lbnRyeSgpLApsZWFkaW5nIHRvIEtB
U0FOIHNsYWItb3V0LW9mLWJvdW5kcyBhY2Nlc3NlcywgYSBnZW5lcmFsIHByb3RlY3Rpb24gZmF1
bHQsCmFuZCBhIGZpbGVzeXN0ZW0gaGFuZy4KClZhbGlkYXRlIGV2ZXJ5IHZhbGlkIGRhdGEgYmxv
Y2sgYWRkcmVzcyBvZiB0aGUgY2x1c3RlciB3aXRoCmYyZnNfaXNfdmFsaWRfYmxrYWRkcihzYmks
IGJsa2FkZHIsIERBVEFfR0VORVJJQ19FTkhBTkNFKSBhbG9uZ3NpZGUgdGhlCmV4aXN0aW5nIE5V
TExfQUREUiBjaGVjayBiZWZvcmUgbW9kaWZ5aW5nIGFueSBtZXRhZGF0YS4gSWYgYW4gaW52YWxp
ZAphZGRyZXNzIGlzIGZvdW5kLCBiYWlsIG91dCB3aXRoIC1FQUdBSU4gc28gdGhlIGNhbGxlciBm
YWxscyBiYWNrIHRvCmYyZnNfd3JpdGVfcmF3X3BhZ2VzKCksIHdoaWNoIHJlamVjdHMgaXQgd2l0
aCAtRUZTQ09SUlVQVEVELgoKRml4ZXM6IDRjOGZmNzA5NWJlZiAoImYyZnM6IHN1cHBvcnQgZGF0
YSBjb21wcmVzc2lvbiIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClJlcG9ydGVkLWJ5OiDD
lnpnw7xuIEvDvGx0ZWtpbiA8b3pndW5rdWx0ZWtpbkBnbWFpbC5jb20+ClNpZ25lZC1vZmYtYnk6
IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KLS0tCiBmcy9mMmZzL2NvbXByZXNzLmMgfCAxMCAr
KysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2ZzL2YyZnMvY29tcHJlc3MuYyBiL2ZzL2YyZnMvY29tcHJlc3MuYwpp
bmRleCA3ODdmYTMxODRjMTYuLjM3ODcxOGZjMmE2NiAxMDA2NDQKLS0tIGEvZnMvZjJmcy9jb21w
cmVzcy5jCisrKyBiL2ZzL2YyZnMvY29tcHJlc3MuYwpAQCAtMTQ4NCw4ICsxNDg0LDE0IEBAIHN0
YXRpYyBpbnQgZjJmc193cml0ZV9jb21wcmVzc2VkX3BhZ2VzKHN0cnVjdCBjb21wcmVzc19jdHgg
KmNjLAogCQlnb3RvIG91dF91bmxvY2tfb3A7CiAKIAlmb3IgKGkgPSAwOyBpIDwgY2MtPmNsdXN0
ZXJfc2l6ZTsgaSsrKSB7Ci0JCWlmIChkYXRhX2Jsa2FkZHIoZG4uaW5vZGUsIGRuLm5vZGVfZW50
cnksCi0JCQkJCWRuLm9mc19pbl9ub2RlICsgaSkgPT0gTlVMTF9BRERSKQorCQlibG9ja190IGJs
a2FkZHIgPSBkYXRhX2Jsa2FkZHIoZG4uaW5vZGUsIGRuLm5vZGVfZW50cnksCisJCQkJCQlkbi5v
ZnNfaW5fbm9kZSArIGkpOworCisJCWlmIChibGthZGRyID09IE5VTExfQUREUikKKwkJCWdvdG8g
b3V0X3B1dF9kbm9kZTsKKwkJLyogb2xkIGJsb2NrcyBhcmUgaW52YWxpZGF0ZWQgYmVsb3csIGRv
bid0IHRydXN0IHRoZSBkbm9kZSAqLworCQlpZiAoX19pc192YWxpZF9kYXRhX2Jsa2FkZHIoYmxr
YWRkcikgJiYKKwkJICAgICFmMmZzX2lzX3ZhbGlkX2Jsa2FkZHIoc2JpLCBibGthZGRyLCBEQVRB
X0dFTkVSSUNfRU5IQU5DRSkpCiAJCQlnb3RvIG91dF9wdXRfZG5vZGU7CiAJfQogCi0tIAoyLjQ5
LjAKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vm
b3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGlu
dXgtZjJmcy1kZXZlbAo=
