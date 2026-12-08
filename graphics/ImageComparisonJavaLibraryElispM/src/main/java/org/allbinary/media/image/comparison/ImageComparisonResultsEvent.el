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
;;;; package org.allbinary.media.image.comparison

(defclass ImageComparisonResultsEvent (AllBinaryEventObject)
  ((f_imageComparisonResult :initform nil)))

    
(defun ImageComparisonResultsEvent.jnew_2 (l_anyType l_imageComparisonInfo)
  (let ((this (make-instance 'ImageComparisonResultsEvent)))
    (ImageComparisonResultsEvent.jinit_2 this l_anyType l_imageComparisonInfo)
    this))

(defun ImageComparisonResultsEvent.jinit_2 (this l_anyType l_imageComparisonInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
     nil)
        (jm_setImageComparisonResult_1 this l_imageComparisonInfo)))
  this)

    
(unless (fboundp 'jm_getImageComparisonResult_0) (cl-defgeneric jm_getImageComparisonResult_0 (this)))
(cl-defmethod jm_getImageComparisonResult_0 ((this ImageComparisonResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageComparisonResult)))))

    
(unless (fboundp 'jm_setImageComparisonResult_1) (cl-defgeneric jm_setImageComparisonResult_1 (this p1)))
(cl-defmethod jm_setImageComparisonResult_1 ((this ImageComparisonResultsEvent) l_imageComparisonResult)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonResult) l_imageComparisonResult))))
(JR.inheritStatics "ImageComparisonResultsEvent" "AllBinaryEventObject")


(JR.classPackage "ImageComparisonResultsEvent" "org.allbinary.media.image.comparison")

