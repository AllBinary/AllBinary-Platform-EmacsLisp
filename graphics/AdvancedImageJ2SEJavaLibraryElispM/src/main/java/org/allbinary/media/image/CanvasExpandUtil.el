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

(defclass CanvasExpandUtil (JObject)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)))

(defvar CanvasExpandUtil.jcell_instance :jnone)
(defun CanvasExpandUtil.jstatic_instance ()
  (when (eq CanvasExpandUtil.jcell_instance :jnone) (setq CanvasExpandUtil.jcell_instance nil) (setq CanvasExpandUtil.jcell_instance (CanvasExpandUtil.jnew_0)))
  CanvasExpandUtil.jcell_instance)
(defun CanvasExpandUtil.jset_instance (value) (setq CanvasExpandUtil.jcell_instance value))
(gv-define-simple-setter CanvasExpandUtil.jstatic_instance CanvasExpandUtil.jset_instance)

(defun CanvasExpandUtil.jnew_0 ()
  (let ((this (make-instance 'CanvasExpandUtil)))
    (CanvasExpandUtil.jinit_0 this)
    this))

(defun CanvasExpandUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
  this)

    
(defun CanvasExpandUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CanvasExpandUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_4) (cl-defgeneric jm_process_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_process_4 ((this CanvasExpandUtil) l_imageProcessorInput l_increaseX l_increaseY l_visitor)
  (let (l_imageUtil l_bufferedImageArray l_subBufferedImageArray l_size l_bufferedImage l_index)
    (cl-block jreturn
        (setf l_imageUtil (ImageUtil.jm_getInstance_0))
        (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
        (setf l_subBufferedImageArray (JR.newArray nil (length l_bufferedImageArray)))
        (setf l_size (length l_bufferedImageArray))
        (setf l_bufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (setf (aref l_subBufferedImageArray l_index) (jm_createBufferedImage_4 l_imageUtil l_bufferedImage (JR.i32 (+ (jm_getWidth_0 l_bufferedImage) l_increaseX)) (JR.i32 (+ (jm_getHeight_0 l_bufferedImage) l_increaseY)) nil))
            (jm_visit_3 l_visitor (aref l_subBufferedImageArray l_index) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) l_index))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "CanvasExpandUtil" "org.allbinary.media.image")

