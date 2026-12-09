Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4AD606A323
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=djHj6J11;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V79+SlnC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=euaYNAyT;
	dkim=neutral header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q9gggb9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:To:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RtUlN7RvWhrafl4XysPqnZ+k/qUeZnbU2GyWNK5mT7M=; b=djHj6J11GP0K7SHBYlU3RDB4EV
	uBbcMOF0UlT7QSVNVa9ksMtsLVMPdTG6T8tC9OncNa7pwGgIWmGidxyeqLadZAwgGvk3j4+C03XRm
	vNXFfx1qL+KfzypRBNA39BD1UC9GRkDIfXSjPc0kHcxK7l0KOflGqEL2cItd/gVVcIdo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbNbK-000000006tf-1r2W;
	Wed, 09 Dec 2026 19:45:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <contectforbusiness@proton.me>)
 id 1xbNbH-000000006tX-0uxb
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 19:45:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Subject:Cc:From:To:Date:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PiH2+0/RX2q4cL+9sTVLHkogGGHJZB97FNEgLihds0Y=; b=V79+SlnC+1Ur5tCDMmVcPCfQrv
 UwK1H3MFhSYIqiC59aDl7/6I6ks3mVulIQ9uJSOU0bQH47iAtYxCZbgsYhde11akDIfYszeV4/a8q
 BvCiBAwr4O5qM9R8dYjdZV6GOhQce7mX+3I5ZEwgJgOtkxeehegMTyzTqTultLX2csFg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Subject:Cc
 :From:To:Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PiH2+0/RX2q4cL+9sTVLHkogGGHJZB97FNEgLihds0Y=; b=euaYNAyTF9UUiKEiSGc5bKW1j4
 Rurf62YrFrvA+13LiwrTb5UkovTGfXQFWmr/KQXnACAuc3ZuCLx0Hs1Xzcva/6OBQ0FdMG6U6/Ge2
 z6w6Id+g/wsf3nQkDvuQj85BNlsrkANYUtjGE4ZDA0HUE/iWbQzm6tsrjWyHoWPQ+ooM=;
Received: from mail-24426.protonmail.ch ([109.224.244.26])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbNbG-000000005Nk-0GVt
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 19:45:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796845505; x=1797104705;
 bh=PiH2+0/RX2q4cL+9sTVLHkogGGHJZB97FNEgLihds0Y=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Q9gggb9RO0YwNxMHKwRPOO5oSurcHrrpgAYXl9+YIkxeLz6cUXslAvPeLfx1uZxZy
 gR/ZAfMKaaLzpPKt6A+Povj5DQ/zOuPElNJU/JDhegsBFugoS9dH88FHzSQlJ66WmP
 F6Z4spv6j0ZF3gxVNN7QMymgkxMdOu8sdPlHfanTG8f1ES84oPSaMWGs9rgzoVQ8mX
 0UBNVVmuS4qFOfkfhlDFYb9nyHenRI+/LrBlSBbF6QA7nHh3orbm5Bgo2tnALGEnpP
 HlmLOA7FRj9Pk8jvyuqKurAwWE/8BMZQ9ypqkXy8PRP7ShQEMeKQklCbCFvjdzGeZW
 A5zsjDWEhROyw==
Date: Wed, 09 Dec 2026 19:45:01 +0000
To: "jaegeuk@kernel.org" <jaegeuk@kernel.org>
Message-ID: <Z7_HtD9O-0A4QEzke0nlG-yJv_wWjU1d-GGMTgyPnC7VacVAh7QhcHQWyvNZB60LhKYoGaVnEV6aMNd3AP3ABmA2p_uAf2WNhfE1GdQ42rU=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: d2dcb03883b348bfd009b004cbb789b2a3dd0153
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbNbG-000000005Nk-0GVt
Subject: [f2fs-dev] [PATCH] f2fs: don't BUG on dirty inode in
 f2fs_post_evict_inode()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: contectforbusiness--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: contectforbusiness@proton.me
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ZjJmc19wb3N0X2V2aWN0X2lub2RlKCkgY2FsbHMgZjJmc19idWdfb24oKSBvbiBGSV9ESVJUWV9J
Tk9ERSBhdGV2aWN0aW9uIHRpbWUuIFdpdGggQ09ORklHX0YyRlNfQ0hFQ0tfRlM9eSB0aGF0IEJV
R3MgdGhlIGtlcm5lbAooZnMvZjJmcy9mMmZzLmg6MzMtMzQpLCB1bmRlciB0aGUgZXhpc3Rpbmcg
IWYyZnNfY3BfZXJyb3IoKSAvCiFTQklfQ1BfRElTQUJMRUQgZ3VhcmQuIFdpdGggQ0hFQ0tfRlM9
biB0aGUgc2FtZSBtYWNybyBpcyBvbmx5CldBUk5fT04oKSBwbHVzIFNCSV9ORUVEX0ZTQ0sgKGZz
L2YyZnMvZjJmcy5oOjM2LTQwKSwgaS5lLiBhCnRvbGVyYXRlZCB3YXJuIGFuZCBmc2NrIGZsYWcs
IGFuZCBubyBTQklfSVNfRElSVFkuCgpPbmUgaW5mZXJyZWQgcm91dGUgdG8gdGhpcyBzdGF0ZTog
ZjJmc191cGRhdGVfaW5vZGVfY2FjaGUoKSBpcwp2b2lkIGFuZCBzaWxlbnRseSByZXR1cm5zIHdo
ZW4gaXRzIGludGVybmFsIG5vZGUgbG9va3VwIGZhaWxzCndpdGggLUVOT0VOVCAoZnMvZjJmcy9p
bm9kZS5jOjc2Ni03Njc7IGZzL2YyZnMvbm9kZS5jOjE1MDQtMTUwOApyZXR1cm5zIC1FTk9FTlQg
Zm9yIE5VTExfQUREUi9ORVdfQUREUikuIGYyZnNfd3JpdGVfaW5vZGUoKSB0aGVuCnJldHVybnMg
MCAoZnMvZjJmcy9pbm9kZS5jOjgxMC04MTMpLCByZXBvcnRpbmcgc3VjY2VzcyBldmVuCnRob3Vn
aCBGSV9ESVJUWV9JTk9ERSByZW1haW5zIHNldCwgYW5kIHRoZSBmMmZzX2lub2RlX2RpcnRpZWQo
KQpzaG9ydC1jaXJjdWl0IHN1cHByZXNzZXMgVkZTIHJlLWRpcnR5aW5nIGZyb20gdGhlcmUgb24u
IFN5emJvdApzaG93cyB0aGlzIGNyYXNoIHZpYSB1bW91bnQgKGdlbmVyaWNfc2h1dGRvd25fc3Vw
ZXIpIG9uIHRoZSBidWcKcGFnZSwgYW5kIHRoZSBsYXRlc3QgY3Jhc2ggb24gMjAyNi0xMi0wOSBv
biBtYXN0ZXIgYTg4MWYwYTggdmlhCmtzd2FwZCBwcnVuZTsgdGhlIGNhbGxlcnMgYXJlIHByb3Zl
biwgdGhlIGV4YWN0IG1lY2hhbmlzbSBmb3IgYQpnaXZlbiBjcmFzaCBpcyBpbmZlcnJlZC4KCktl
ZXAgdGhlIGd1YXJkOiBkaXJ0eS1hdC1ldmljdCBpcyBleHBlY3RlZCB3aGVuIGNoZWNrcG9pbnRp
bmcKaGFzIHN0b3BwZWQuIFVuZGVyIGNwX2Vycm9yLCBmMmZzX3dyaXRlX2lub2RlKCkgcmV0dXJu
cyAtRUlPCndpdGhvdXQgY2xlYXJpbmcgRklfRElSVFlfSU5PREUgKGZzL2YyZnMvaW5vZGUuYzo3
OTgtNzk5KTsgd2l0aApTQklfQ1BfRElTQUJMRUQgYW5kIG5vIHNwYWNlIGl0IHJldHVybnMgLUVO
T1NQQyBhZnRlcgpyZS1kaXJ0eWluZyAoZnMvZjJmcy9pbm9kZS5jOjgwMS04MDQpLiBXYXJuIGFu
ZCBzZXQgdGhlIGZzY2sKZmxhZ3Mgb25seSB1bmRlciB0aGUgc2FtZSBjb25kaXRpb24gdGhhdCBw
cmV2aW91c2x5IEJVR2dlZCwKbWF0Y2hpbmcgdGhlIENIRUNLX0ZTPW4gdG9sZXJhbmNlIHVuZGVy
IHRoZSBndWFyZCAod2FybiArClNCSV9ORUVEX0ZTQ0spLCBub3cgYWxzbyBzZXR0aW5nIFNCSV9J
U19ESVJUWSBmb3IgcGVyc2lzdGVuY2UsCmFuZCBzdGF5IHNpbGVudCBpbiB0aGUgZXhjbHVkZWQg
c3RhdGVzIGFzIHRvZGF5LgoKU2V0IFNCSV9JU19ESVJUWSB0b2dldGhlciB3aXRoIFNCSV9ORUVE
X0ZTQ0sgKHByZWNlZGVudHM6CmZzL2YyZnMvZmlsZS5jOjI1NzktMjU4MSBzZXRzIGJvdGg7IGZz
L2YyZnMvY2hlY2twb2ludC5jOjE5MTkKcmUtZGlydGllcyB0aGUgc3VwZXJibG9jayB0aGUgc2Ft
ZSB3YXkpLiBTQklfTkVFRF9GU0NLIGFsb25lIGlzCmluLW1lbW9yeSBvbmx5OyBTQklfSVNfRElS
VFksIHRoZSBzdXBlcmJsb2NrLWRpcnR5IHN0YXRlLCBtYWtlcwpmMmZzX3B1dF9zdXBlcigpIHJ1
biBhIGNoZWNrcG9pbnQsIHNvIHVwZGF0ZV9ja3B0X2ZsYWdzKCkgY29waWVzCkNQX0ZTQ0tfRkxB
RyB0byBkaXNrLiBPbiByZWFkLW9ubHkgbW91bnRzIHRoZSB3YXJuIHN0aWxsIGZpcmVzLApidXQg
bm8gY2hlY2twb2ludCBjYW4gcGVyc2lzdCBORUVEX0ZTQ0sgKC1FUk9GUyksIHNvIHRoZXJlIGl0
CnJlbWFpbnMgaW4tbWVtb3J5IG9ubHkuCgpVc2UgcGxhaW4gZjJmc193YXJuKCksIGFzIGJvdGgg
ZGVsZXRlLXBhdGggcHJlY2VkZW50cyBkbzogdGhlCnJlc3RvcmVkIGd1YXJkIGJvdW5kcyB0aGlz
IHRvIGFub21hbG91cyBjcC1vayBldmljdGlvbnMsIGFuZApwbGFpbiB3YXJuIGF2b2lkcyB0aGUg
c2luZ2xlIGdsb2JhbCBmMmZzIHJhdGVsaW1pdCBidWNrZXQgc2hhcmVkCndpdGggZm9vdGVyIHdh
cm5zLCB3aGljaCBjb3VsZCBzdXBwcmVzcyB0aGUgb25seSBzaWduYWwuIExlYXZlCmYyZnNfaW5v
ZGVfc3luY2VkKCkgYmVsb3cgdW5jaGFuZ2VkOiBpdCB1bmxpbmtzIHRoZSBpbm9kZSBmcm9tCkRJ
UlRZX01FVEEgYW5kIGNsZWFycyBGSV9ESVJUWV9JTk9ERTsgaXQgZG9lcyBub3Qgc3luYyBhbnl0
aGluZy4KRG8gbm90IGNoYW5nZSB0aGUgcHJvZHVjZXJzOiB0aGUgc2lsZW50IC1FTk9FTlQgYWJv
dmUgcmVtYWlucyBhCmZvbGxvdy11cCwgYW5kIGEgY3Jhc2ggYmVmb3JlIGV2aWN0IGFscmVhZHkg
bG9zdCB0aGlzIHNpZ25hbAp0b2RheSwgc28gdGhlcmUgaXMgbm8gcmVncmVzc2lvbi4gTGVhdmUg
dGhlIGFkamFjZW50CmdldF9kaXJ0eV9wYWdlcygpIEJVRyBpbiBmMmZzX3ByZV9ldmljdF9pbm9k
ZSgpCihmcy9mMmZzL2lub2RlLmM6ODc3KSB1bnRvdWNoZWQ6IGl0IGlzIGEgZGlmZmVyZW50IGlu
dmFyaWFudCwKY2hlY2tlZCBhZnRlciB0cnVuY2F0ZV9pbm9kZV9wYWdlc19maW5hbCgpLiBUaGlz
IHBhdGNoIGNhcnJpZXMKbm8gRml4ZXMgdGFnOiBzeXpib3QncyBjYXVzZS1iaXNlY3QgcG9pbnRz
IGF0IGFjZmY5NDA5ZGQ0MAoobGF6eXRpbWUgcmV2ZXJ0KSwgYnV0IHRoYXQgcmFjeSBBSSBiaXNl
Y3QgaXMgdW5wcm92ZW4KYXR0cmlidXRpb24gYW5kIHJlLWV4cG9zZWQgcmF0aGVyIHRoYW4gaW50
cm9kdWNlZCB0aGUgc3RhdGUsIHNvCml0IGlzIG5vdCBjaXRlZCBhcyBlc3RhYmxpc2hlZC4KClRl
c3Rpbmc6IHN5emJvdCBzdGlsbCBjcmFzaGVzIHRoaXMgb24gY3VycmVudCBtYXN0ZXIgKGxhdGVz
dAoyMDI2LTEyLTA5LCBhODgxZjBhOCkuIExvY2FsbHk6IGdpdCBhcHBseSAtLWNoZWNrIGNsZWFu
IGFnYWluc3QKMzY3MjdlMzNkYzZhOyBjaGVja3BhdGNoIC0tc3RyaWN0IDAgZXJyb3JzICgxIGp1
c3RpZmllZCBGaXhlcwpoZXVyaXN0aWMgd2FybmluZyk7IFFFTVUgaGFybmVzcyBpbgpodHRwczov
L2dpdGh1Yi5jb20vdGhpc2lzZm9ybGVhcm4va3Byb29mIGJ1aWxkcyB0aGUgcGlubmVkCmtlcm5l
bCB3aXRoIEYyRlNfQ0hFQ0tfRlMgKyBmYXVsdCBpbmplY3Rpb24gYW5kIGJvb3RzIHRoZQpzeXpi
b3QgaW1hZ2Ugd2l0aCBpbmplY3Rpb24gYXJtZWQuCgpSZXBvcnRlZC1ieTogc3l6Ym90KzVjODFl
YjhjMGEzODBmYTU3OGI1QHN5emthbGxlci5hcHBzcG90bWFpbC5jb20KQ2xvc2VzOiBodHRwczov
L3N5emthbGxlci5hcHBzcG90LmNvbS9idWc/ZXh0aWQ9NWM4MWViOGMwYTM4MGZhNTc4YjUKU2ln
bmVkLW9mZi1ieTogVmFpYmhhdiBBZ2Fyd2FsIDxjb250ZWN0Zm9yYnVzaW5lc3NAcHJvdG9uLm1l
PgotLS0KwqBmcy9mMmZzL2lub2RlLmMgfCAxMCArKysrKysrKy0tCsKgMSBmaWxlIGNoYW5nZWQs
IDggaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9mcy9mMmZzL2lu
b2RlLmMgYi9mcy9mMmZzL2lub2RlLmMKaW5kZXggOTE2NGEyYi4uMDBiMGUxNSAxMDA2NDQKLS0t
IGEvZnMvZjJmcy9pbm9kZS5jCisrKyBiL2ZzL2YyZnMvaW5vZGUuYwpAQCAtOTg0LDggKzk4NCwx
NCBAQCBzdGF0aWMgdm9pZCBmMmZzX3Bvc3RfZXZpY3RfaW5vZGUoc3RydWN0IGlub2RlICppbm9k
ZSkKwqAgYXRvbWljX3JlYWQoJmZpLT5pX2NvbXByX2Jsb2NrcykpOwoKwqAgaWYgKGxpa2VseSgh
ZjJmc19jcF9lcnJvcihzYmkpICYmCi0gIWlzX3NiaV9mbGFnX3NldChzYmksIFNCSV9DUF9ESVNB
QkxFRCkpKQotIGYyZnNfYnVnX29uKHNiaSwgaXNfaW5vZGVfZmxhZ19zZXQoaW5vZGUsIEZJX0RJ
UlRZX0lOT0RFKSk7CisgIWlzX3NiaV9mbGFnX3NldChzYmksIFNCSV9DUF9ESVNBQkxFRCkpICYm
CisgaXNfaW5vZGVfZmxhZ19zZXQoaW5vZGUsIEZJX0RJUlRZX0lOT0RFKSkgeworIGYyZnNfd2Fy
bihzYmksCisgwqAiJXM6IGlub2RlIGlzIGRpcnR5LCBpbm86JWxsdSIsIF9fZnVuY19fLAorIMKg
aW5vZGUtPmlfaW5vKTsKKyBzZXRfc2JpX2ZsYWcoc2JpLCBTQklfTkVFRF9GU0NLKTsKKyBzZXRf
c2JpX2ZsYWcoc2JpLCBTQklfSVNfRElSVFkpOworIH0KCsKgIC8qCsKgICogYW55d2F5LCBpdCBu
ZWVkcyB0byByZW1vdmUgdGhlIGlub2RlIGZyb20gc2JpLT5pbm9kZV9saXN0W0RJUlRZX01FVEFd
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgt
ZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3Jn
ZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgt
ZjJmcy1kZXZlbAo=
