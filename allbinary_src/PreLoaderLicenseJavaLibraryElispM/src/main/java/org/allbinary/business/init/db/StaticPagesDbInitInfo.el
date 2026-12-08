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

(defclass StaticPagesDbInitInfo (DbInitInfo)
  ())

(defvar StaticPagesDbInitInfo.jcell_INITFILE :jnone)
(defun StaticPagesDbInitInfo.jstatic_INITFILE ()
  (when (eq StaticPagesDbInitInfo.jcell_INITFILE :jnone) (setq StaticPagesDbInitInfo.jcell_INITFILE nil) (setq StaticPagesDbInitInfo.jcell_INITFILE "staticpagesbinitdata.dat"))
  StaticPagesDbInitInfo.jcell_INITFILE)
(defun StaticPagesDbInitInfo.jset_INITFILE (value) (setq StaticPagesDbInitInfo.jcell_INITFILE value))
(gv-define-simple-setter StaticPagesDbInitInfo.jstatic_INITFILE StaticPagesDbInitInfo.jset_INITFILE)

    
(defun StaticPagesDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'StaticPagesDbInitInfo)))
    (StaticPagesDbInitInfo.jinit_0 this)
    this))

(defun StaticPagesDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (StaticPagesDbInitInfo.jstatic_INITFILE) t) nil)))
  this)

    
(defun StaticPagesDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'StaticPagesDbInitInfo)))
    (StaticPagesDbInitInfo.jinit_1 this l_read)
    this))

(defun StaticPagesDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (StaticPagesDbInitInfo.jstatic_INITFILE) l_read) nil)))
  this)
(JR.inheritStatics "StaticPagesDbInitInfo" "DbInitInfo")


(JR.classPackage "StaticPagesDbInitInfo" "org.allbinary.business.init.db")

