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
;;;; package org.allbinary.media.image.search

(defclass ImageComparisonSearchResultsEvent (AllBinaryEventObject)
  ((f_imageComparisonSearch :initform nil)))

    
(defun ImageComparisonSearchResultsEvent.jnew_2 (l_anyType l_imageComparisonSearch)
  (let ((this (make-instance 'ImageComparisonSearchResultsEvent)))
    (ImageComparisonSearchResultsEvent.jinit_2 this l_anyType l_imageComparisonSearch)
    this))

(defun ImageComparisonSearchResultsEvent.jinit_2 (this l_anyType l_imageComparisonSearch)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
     nil)
        (jm_setImageComparisonSearch_1 this l_imageComparisonSearch)))
  this)

    
(unless (fboundp 'jm_getImageComparisonSearch_0) (cl-defgeneric jm_getImageComparisonSearch_0 (this)))
(cl-defmethod jm_getImageComparisonSearch_0 ((this ImageComparisonSearchResultsEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageComparisonSearch)))))

    
(unless (fboundp 'jm_setImageComparisonSearch_1) (cl-defgeneric jm_setImageComparisonSearch_1 (this p1)))
(cl-defmethod jm_setImageComparisonSearch_1 ((this ImageComparisonSearchResultsEvent) l_imageComparisonSearch)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonSearch) l_imageComparisonSearch))))
(JR.inheritStatics "ImageComparisonSearchResultsEvent" "AllBinaryEventObject")


(JR.classPackage "ImageComparisonSearchResultsEvent" "org.allbinary.media.image.search")

