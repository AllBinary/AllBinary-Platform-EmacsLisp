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
;;;; package org.allbinary.business.init.db

(defclass UserDbInitInfo (DbInitInfo)
  ())

(defvar UserDbInitInfo.jcell_INITFILE :jnone)
(defun UserDbInitInfo.jstatic_INITFILE ()
  (when (eq UserDbInitInfo.jcell_INITFILE :jnone) (setq UserDbInitInfo.jcell_INITFILE nil) (setq UserDbInitInfo.jcell_INITFILE "userdbinitdata.dat"))
  UserDbInitInfo.jcell_INITFILE)
(defun UserDbInitInfo.jset_INITFILE (value) (setq UserDbInitInfo.jcell_INITFILE value))
(gv-define-simple-setter UserDbInitInfo.jstatic_INITFILE UserDbInitInfo.jset_INITFILE)

    
(defun UserDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'UserDbInitInfo)))
    (UserDbInitInfo.jinit_0 this)
    this))

(defun UserDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (UserDbInitInfo.jstatic_INITFILE) t) nil)))
  this)

    
(defun UserDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'UserDbInitInfo)))
    (UserDbInitInfo.jinit_1 this l_read)
    this))

(defun UserDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (UserDbInitInfo.jstatic_INITFILE) l_read) nil)))
  this)
(JR.inheritStatics "UserDbInitInfo" "DbInitInfo")


(JR.classPackage "UserDbInitInfo" "org.allbinary.business.init.db")

