;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.http.request.session

(defclass WeblisketSessionData (JObject)
  ())

(defvar WeblisketSessionData.jcell_INVALIDATESESSION :jnone)
(defun WeblisketSessionData.jstatic_INVALIDATESESSION ()
  (when (eq WeblisketSessionData.jcell_INVALIDATESESSION :jnone) (setq WeblisketSessionData.jcell_INVALIDATESESSION nil) (setq WeblisketSessionData.jcell_INVALIDATESESSION "SESSION_INVALIDATE_SESSION"))
  WeblisketSessionData.jcell_INVALIDATESESSION)
(defun WeblisketSessionData.jset_INVALIDATESESSION (value) (setq WeblisketSessionData.jcell_INVALIDATESESSION value))
(gv-define-simple-setter WeblisketSessionData.jstatic_INVALIDATESESSION WeblisketSessionData.jset_INVALIDATESESSION)

(defvar WeblisketSessionData.jcell_ATTEMPTS :jnone)
(defun WeblisketSessionData.jstatic_ATTEMPTS ()
  (when (eq WeblisketSessionData.jcell_ATTEMPTS :jnone) (setq WeblisketSessionData.jcell_ATTEMPTS nil) (setq WeblisketSessionData.jcell_ATTEMPTS "SESSION_ATTEMPTS"))
  WeblisketSessionData.jcell_ATTEMPTS)
(defun WeblisketSessionData.jset_ATTEMPTS (value) (setq WeblisketSessionData.jcell_ATTEMPTS value))
(gv-define-simple-setter WeblisketSessionData.jstatic_ATTEMPTS WeblisketSessionData.jset_ATTEMPTS)

(defvar WeblisketSessionData.jcell_TIMEOUT :jnone)
(defun WeblisketSessionData.jstatic_TIMEOUT ()
  (when (eq WeblisketSessionData.jcell_TIMEOUT :jnone) (setq WeblisketSessionData.jcell_TIMEOUT nil) (setq WeblisketSessionData.jcell_TIMEOUT "SESSION_TIMEOUT"))
  WeblisketSessionData.jcell_TIMEOUT)
(defun WeblisketSessionData.jset_TIMEOUT (value) (setq WeblisketSessionData.jcell_TIMEOUT value))
(gv-define-simple-setter WeblisketSessionData.jstatic_TIMEOUT WeblisketSessionData.jset_TIMEOUT)

(defvar WeblisketSessionData.jcell_REMOVABLEUSERNAME :jnone)
(defun WeblisketSessionData.jstatic_REMOVABLEUSERNAME ()
  (when (eq WeblisketSessionData.jcell_REMOVABLEUSERNAME :jnone) (setq WeblisketSessionData.jcell_REMOVABLEUSERNAME nil) (setq WeblisketSessionData.jcell_REMOVABLEUSERNAME "SESSION_REMOVABLE_USER_NAME"))
  WeblisketSessionData.jcell_REMOVABLEUSERNAME)
(defun WeblisketSessionData.jset_REMOVABLEUSERNAME (value) (setq WeblisketSessionData.jcell_REMOVABLEUSERNAME value))
(gv-define-simple-setter WeblisketSessionData.jstatic_REMOVABLEUSERNAME WeblisketSessionData.jset_REMOVABLEUSERNAME)

(defvar WeblisketSessionData.jcell_REMOVABLEPASSWORD :jnone)
(defun WeblisketSessionData.jstatic_REMOVABLEPASSWORD ()
  (when (eq WeblisketSessionData.jcell_REMOVABLEPASSWORD :jnone) (setq WeblisketSessionData.jcell_REMOVABLEPASSWORD nil) (setq WeblisketSessionData.jcell_REMOVABLEPASSWORD "SESSION_REMOVABLE_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLEPASSWORD)
(defun WeblisketSessionData.jset_REMOVABLEPASSWORD (value) (setq WeblisketSessionData.jcell_REMOVABLEPASSWORD value))
(gv-define-simple-setter WeblisketSessionData.jstatic_REMOVABLEPASSWORD WeblisketSessionData.jset_REMOVABLEPASSWORD)

(defvar WeblisketSessionData.jcell_REMOVABLENEWPASSWORD :jnone)
(defun WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD ()
  (when (eq WeblisketSessionData.jcell_REMOVABLENEWPASSWORD :jnone) (setq WeblisketSessionData.jcell_REMOVABLENEWPASSWORD nil) (setq WeblisketSessionData.jcell_REMOVABLENEWPASSWORD "SESSION_REMOVABLE_NEW_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLENEWPASSWORD)
(defun WeblisketSessionData.jset_REMOVABLENEWPASSWORD (value) (setq WeblisketSessionData.jcell_REMOVABLENEWPASSWORD value))
(gv-define-simple-setter WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD WeblisketSessionData.jset_REMOVABLENEWPASSWORD)

(defvar WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD :jnone)
(defun WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD ()
  (when (eq WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD :jnone) (setq WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD nil) (setq WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"))
  WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD)
(defun WeblisketSessionData.jset_REMOVABLEREENTERNEWPASSWORD (value) (setq WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD value))
(gv-define-simple-setter WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD WeblisketSessionData.jset_REMOVABLEREENTERNEWPASSWORD)

(defvar WeblisketSessionData.jcell_AUTHENTICATED :jnone)
(defun WeblisketSessionData.jstatic_AUTHENTICATED ()
  (when (eq WeblisketSessionData.jcell_AUTHENTICATED :jnone) (setq WeblisketSessionData.jcell_AUTHENTICATED nil) (setq WeblisketSessionData.jcell_AUTHENTICATED "SESSION_AUTHENTICATED"))
  WeblisketSessionData.jcell_AUTHENTICATED)
(defun WeblisketSessionData.jset_AUTHENTICATED (value) (setq WeblisketSessionData.jcell_AUTHENTICATED value))
(gv-define-simple-setter WeblisketSessionData.jstatic_AUTHENTICATED WeblisketSessionData.jset_AUTHENTICATED)

    
(defun WeblisketSessionData.jnew_0 ()
  (let ((this (make-instance 'WeblisketSessionData)))
    (WeblisketSessionData.jinit_0 this)
    this))

(defun WeblisketSessionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "WeblisketSessionData" "org.allbinary.logic.communication.http.request.session")

