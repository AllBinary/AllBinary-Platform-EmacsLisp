;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.animation.image

(defclass ScaleProcessor (ScaleBaseProcessor)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageScaleUtil :initform nil)))

(defvar ScaleProcessor.jcell_instanceC :jnone)
(defun ScaleProcessor.jstatic_instanceC ()
  (when (eq ScaleProcessor.jcell_instanceC :jnone) (setq ScaleProcessor.jcell_instanceC nil) (setq ScaleProcessor.jcell_instanceC (ScaleProcessor.jnew_0)))
  ScaleProcessor.jcell_instanceC)
(defun ScaleProcessor.jset_instanceC (value) (setq ScaleProcessor.jcell_instanceC value))
(gv-define-simple-setter ScaleProcessor.jstatic_instanceC ScaleProcessor.jset_instanceC)

(defun ScaleProcessor.jnew_0 ()
  (let ((this (make-instance 'ScaleProcessor)))
    (ScaleProcessor.jinit_0 this)
    this))

(defun ScaleProcessor.jinit_0 (this)
  (JR.superInit "ScaleBaseProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
  this)

    
(defun ScaleProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScaleProcessor.jstatic_instanceC)))))

    
(unless (fboundp 'jm_update_8) (cl-defgeneric jm_update_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_update_8 ((this ScaleProcessor) l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY)
  (if (or (and l_originalImage (with-no-warnings (cl-next-method-p)) (cl-find-class 'Image) (not (JR.instanceOf l_originalImage 'Image)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_scale2_8 (JR.lexicalField this 'f_imageScaleUtil) l_originalImage l_originalImageArray l_ximageToShowArray l_unused l_scaleX l_scaleY l_maxScaleX l_maxScaleY)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
(JR.inheritStatics "ScaleProcessor" "ScaleBaseProcessor")


(JR.classPackage "ScaleProcessor" "org.allbinary.animation.image")

