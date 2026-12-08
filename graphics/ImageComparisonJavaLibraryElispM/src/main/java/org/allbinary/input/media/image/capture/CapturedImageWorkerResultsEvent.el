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
;;;; package org.allbinary.input.media.image.capture

(defclass CapturedImageWorkerResultsEvent (AllBinaryEventObject)
  ((f_frame :initform nil)
   (f_bufferedImage :initform nil)))

    
(defun CapturedImageWorkerResultsEvent.jnew_3 (l_anyType l_frame l_bufferedImage)
  (let ((this (make-instance 'CapturedImageWorkerResultsEvent)))
    (CapturedImageWorkerResultsEvent.jinit_3 this l_anyType l_frame l_bufferedImage)
    this))

(defun CapturedImageWorkerResultsEvent.jinit_3 (this l_anyType l_frame l_bufferedImage)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    
     nil)
        (setf (JR.lexicalField this 'f_frame) l_frame)
        (jm_setBufferedImage_1 this l_bufferedImage)))
  this)

    
(unless (fboundp 'jm_getBufferedImage_0) (cl-defgeneric jm_getBufferedImage_0 (this)))
(cl-defmethod jm_getBufferedImage_0 ((this CapturedImageWorkerResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImage)))))

    
(unless (fboundp 'jm_setBufferedImage_1) (cl-defgeneric jm_setBufferedImage_1 (this p1)))
(cl-defmethod jm_setBufferedImage_1 ((this CapturedImageWorkerResultsEvent) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bufferedImage) l_bufferedImage))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this CapturedImageWorkerResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))
(JR.inheritStatics "CapturedImageWorkerResultsEvent" "AllBinaryEventObject")


(JR.classPackage "CapturedImageWorkerResultsEvent" "org.allbinary.input.media.image.capture")

