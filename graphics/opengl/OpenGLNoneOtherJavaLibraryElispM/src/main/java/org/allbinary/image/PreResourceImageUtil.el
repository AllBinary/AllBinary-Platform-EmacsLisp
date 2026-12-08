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
;;;; package org.allbinary.image

(defclass PreResourceImageUtil (JObject)
  ())

(defvar PreResourceImageUtil.jcell_instance :jnone)
(defun PreResourceImageUtil.jstatic_instance ()
  (when (eq PreResourceImageUtil.jcell_instance :jnone) (setq PreResourceImageUtil.jcell_instance nil) (setq PreResourceImageUtil.jcell_instance (PreResourceImageUtil.jnew_0)))
  PreResourceImageUtil.jcell_instance)
(defun PreResourceImageUtil.jset_instance (value) (setq PreResourceImageUtil.jcell_instance value))
(gv-define-simple-setter PreResourceImageUtil.jstatic_instance PreResourceImageUtil.jset_instance)

(defun PreResourceImageUtil.jnew_0 ()
  (let ((this (make-instance 'PreResourceImageUtil)))
    (PreResourceImageUtil.jinit_0 this)
    this))

(defun PreResourceImageUtil.jinit_0 (this)
  this)

    
(defun PreResourceImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PreResourceImageUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_encapsulate_1) (cl-defgeneric jm_encapsulate_1 (this p1)))
(cl-defmethod jm_encapsulate_1 ((this PreResourceImageUtil) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_updateGL_2) (cl-defgeneric jm_updateGL_2 (this p1 p2)))
(cl-defmethod jm_updateGL_2 ((this PreResourceImageUtil) l_gl l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this PreResourceImageUtil) l_graphics l_image)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "PreResourceImageUtil" "org.allbinary.image")

