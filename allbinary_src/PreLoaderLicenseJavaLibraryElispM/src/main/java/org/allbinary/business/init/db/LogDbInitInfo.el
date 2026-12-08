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

(defclass LogDbInitInfo (DbInitInfo)
  ())

(defvar LogDbInitInfo.jcell_INITFILE :jnone)
(defun LogDbInitInfo.jstatic_INITFILE ()
  (when (eq LogDbInitInfo.jcell_INITFILE :jnone) (setq LogDbInitInfo.jcell_INITFILE nil) (setq LogDbInitInfo.jcell_INITFILE "logdbinitdata.dat"))
  LogDbInitInfo.jcell_INITFILE)
(defun LogDbInitInfo.jset_INITFILE (value) (setq LogDbInitInfo.jcell_INITFILE value))
(gv-define-simple-setter LogDbInitInfo.jstatic_INITFILE LogDbInitInfo.jset_INITFILE)

    
(defun LogDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'LogDbInitInfo)))
    (LogDbInitInfo.jinit_0 this)
    this))

(defun LogDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (LogDbInitInfo.jstatic_INITFILE) t) nil)))
  this)

    
(defun LogDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'LogDbInitInfo)))
    (LogDbInitInfo.jinit_1 this l_read)
    this))

(defun LogDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (LogDbInitInfo.jstatic_INITFILE) l_read) nil)))
  this)
(JR.inheritStatics "LogDbInitInfo" "DbInitInfo")


(JR.classPackage "LogDbInitInfo" "org.allbinary.business.init.db")

