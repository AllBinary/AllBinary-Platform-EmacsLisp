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
;;;; package org.allbinary.media.image

(defclass CanvasTrimUtil (JObject)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)))

(defvar CanvasTrimUtil.jcell_instance :jnone)
(defun CanvasTrimUtil.jstatic_instance ()
  (when (eq CanvasTrimUtil.jcell_instance :jnone) (setq CanvasTrimUtil.jcell_instance nil) (setq CanvasTrimUtil.jcell_instance (CanvasTrimUtil.jnew_0)))
  CanvasTrimUtil.jcell_instance)
(defun CanvasTrimUtil.jset_instance (value) (setq CanvasTrimUtil.jcell_instance value))
(gv-define-simple-setter CanvasTrimUtil.jstatic_instance CanvasTrimUtil.jset_instance)

(defun CanvasTrimUtil.jnew_0 ()
  (let ((this (make-instance 'CanvasTrimUtil)))
    (CanvasTrimUtil.jinit_0 this)
    this))

(defun CanvasTrimUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
  this)

    
(defun CanvasTrimUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CanvasTrimUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_6) (cl-defgeneric jm_process_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_process_6 ((this CanvasTrimUtil) l_imageProcessorInput l_cutCanvasFromLeftReduction l_cutCanvasFromTopReduction l_cutCanvasFromRightReduction l_cutCanvasFromBottomReduction l_visitor)
  (let (l_bufferedImageArray l_subBufferedImageArray l_size l_bufferedImage l_index)
    (cl-block jreturn
        (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
        (setf l_subBufferedImageArray (JR.newArray nil (length l_bufferedImageArray)))
        (setf l_size (length l_bufferedImageArray))
        (setf l_bufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf (aref l_subBufferedImageArray l_index) (jm_getSubimage_4 l_bufferedImage l_cutCanvasFromLeftReduction l_cutCanvasFromTopReduction (JR.i32 (- (JR.i32 (- (jm_getWidth_0 l_bufferedImage) l_cutCanvasFromLeftReduction)) l_cutCanvasFromRightReduction)) (JR.i32 (- (JR.i32 (- (jm_getHeight_0 l_bufferedImage) l_cutCanvasFromTopReduction)) l_cutCanvasFromBottomReduction))))
            (jm_visit_3 l_visitor (aref l_subBufferedImageArray l_index) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) l_index))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "CanvasTrimUtil" "org.allbinary.media.image")

