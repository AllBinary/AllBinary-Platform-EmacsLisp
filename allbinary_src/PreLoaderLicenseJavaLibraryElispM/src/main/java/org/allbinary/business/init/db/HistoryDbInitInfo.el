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

(defclass HistoryDbInitInfo (DbInitInfo)
  ())

(defvar HistoryDbInitInfo.jcell_INITFILE :jnone)
(defun HistoryDbInitInfo.jstatic_INITFILE ()
  (when (eq HistoryDbInitInfo.jcell_INITFILE :jnone) (setq HistoryDbInitInfo.jcell_INITFILE nil) (setq HistoryDbInitInfo.jcell_INITFILE "historydbinitdata.dat"))
  HistoryDbInitInfo.jcell_INITFILE)
(defun HistoryDbInitInfo.jset_INITFILE (value) (setq HistoryDbInitInfo.jcell_INITFILE value))
(gv-define-simple-setter HistoryDbInitInfo.jstatic_INITFILE HistoryDbInitInfo.jset_INITFILE)

    
(defun HistoryDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'HistoryDbInitInfo)))
    (HistoryDbInitInfo.jinit_0 this)
    this))

(defun HistoryDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (HistoryDbInitInfo.jstatic_INITFILE) t) nil)))
  this)

    
(defun HistoryDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'HistoryDbInitInfo)))
    (HistoryDbInitInfo.jinit_1 this l_read)
    this))

(defun HistoryDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (HistoryDbInitInfo.jstatic_INITFILE) l_read) nil)))
  this)
(JR.inheritStatics "HistoryDbInitInfo" "DbInitInfo")


(JR.classPackage "HistoryDbInitInfo" "org.allbinary.business.init.db")

