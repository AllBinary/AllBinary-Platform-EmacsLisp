;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.logic

(defclass ABSystemWrapper (JObject)
  ())

(defvar ABSystemWrapper.jcell_instance :jnone)
(defun ABSystemWrapper.jstatic_instance ()
  (when (eq ABSystemWrapper.jcell_instance :jnone) (setq ABSystemWrapper.jcell_instance nil) (setq ABSystemWrapper.jcell_instance (ABSystemWrapper.jnew_0)))
  ABSystemWrapper.jcell_instance)
(defun ABSystemWrapper.jset_instance (value) (setq ABSystemWrapper.jcell_instance value))
(gv-define-simple-setter ABSystemWrapper.jstatic_instance ABSystemWrapper.jset_instance)

(defun ABSystemWrapper.jnew_0 ()
  (let ((this (make-instance 'ABSystemWrapper)))
    (ABSystemWrapper.jinit_0 this)
    this))

(defun ABSystemWrapper.jinit_0 (this)
  this)

    
(defun ABSystemWrapper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ABSystemWrapper.jstatic_instance)))))

    
(unless (fboundp 'jm_arraycopy_5) (cl-defgeneric jm_arraycopy_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_arraycopy_5 ((this ABSystemWrapper) l_src l_srcPos l_dest l_destPos l_length)
  (let ()
    (cl-block jreturn
        (JR.arraycopy l_src l_srcPos l_dest l_destPos l_length))))

    
(unless (fboundp 'jm_currentTimeMillis_0) (cl-defgeneric jm_currentTimeMillis_0 (this)))
(cl-defmethod jm_currentTimeMillis_0 ((this ABSystemWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.currentTimeMillis)))))


(JR.classPackage "ABSystemWrapper" "org.allbinary.logic")

