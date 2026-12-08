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
;;;; package org.allbinary.canvas

(defclass Processor (JObject)
  ())

(defvar Processor.jcell_SINGLETON :jnone)
(defun Processor.jstatic_SINGLETON ()
  (when (eq Processor.jcell_SINGLETON :jnone) (setq Processor.jcell_SINGLETON nil) (setq Processor.jcell_SINGLETON (Processor.jnew_0)))
  Processor.jcell_SINGLETON)
(defun Processor.jset_SINGLETON (value) (setq Processor.jcell_SINGLETON value))
(gv-define-simple-setter Processor.jstatic_SINGLETON Processor.jset_SINGLETON)

(defun Processor.jnew_0 ()
  (let ((this (make-instance 'Processor)))
    (Processor.jinit_0 this)
    this))

(defun Processor.jinit_0 (this)
  this)

    
(defun Processor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Processor.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this Processor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processt_1) (cl-defgeneric jm_processt_1 (this p1)))
(cl-defmethod jm_processt_1 ((this Processor) l_timeDelta)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "Processor" "org.allbinary.canvas")

