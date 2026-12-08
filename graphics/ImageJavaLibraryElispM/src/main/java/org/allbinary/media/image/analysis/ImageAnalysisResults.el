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
;;;; package org.allbinary.media.image.analysis

(defclass ImageAnalysisResults (JObject)
  ((f_imageColorRangeResults :initform nil)
   (f_imageColorResults :initform nil)
   (f_averageAmbientLevel :initform 0.0)))

    
(defun ImageAnalysisResults.jnew_0 ()
  (let ((this (make-instance 'ImageAnalysisResults)))
    (ImageAnalysisResults.jinit_0 this)
    this))

(defun ImageAnalysisResults.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageColorRangeResults) (ImageColorRangeResults.jnew_0))
        (setf (JR.lexicalField this 'f_imageColorResults) (ImageColorResults.jnew_0))))
  this)

    
(unless (fboundp 'jm_getImageColorRangeResults_0) (cl-defgeneric jm_getImageColorRangeResults_0 (this)))
(cl-defmethod jm_getImageColorRangeResults_0 ((this ImageAnalysisResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageColorRangeResults)))))

    
(unless (fboundp 'jm_setImageColorRangeResults_1) (cl-defgeneric jm_setImageColorRangeResults_1 (this p1)))
(cl-defmethod jm_setImageColorRangeResults_1 ((this ImageAnalysisResults) l_imageColorRangeResults)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageColorRangeResults) l_imageColorRangeResults))))

    
(unless (fboundp 'jm_getAverageAmbientLevel_0) (cl-defgeneric jm_getAverageAmbientLevel_0 (this)))
(cl-defmethod jm_getAverageAmbientLevel_0 ((this ImageAnalysisResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_averageAmbientLevel)))))

    
(unless (fboundp 'jm_setAverageAmbientLevel_1) (cl-defgeneric jm_setAverageAmbientLevel_1 (this p1)))
(cl-defmethod jm_setAverageAmbientLevel_1 ((this ImageAnalysisResults) l_averageAmbientLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_averageAmbientLevel) l_averageAmbientLevel))))

    
(unless (fboundp 'jm_getImageColorResults_0) (cl-defgeneric jm_getImageColorResults_0 (this)))
(cl-defmethod jm_getImageColorResults_0 ((this ImageAnalysisResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageColorResults)))))

    
(unless (fboundp 'jm_setImageColorResults_1) (cl-defgeneric jm_setImageColorResults_1 (this p1)))
(cl-defmethod jm_setImageColorResults_1 ((this ImageAnalysisResults) l_imageColorResults)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageColorResults) l_imageColorResults))))


(JR.classPackage "ImageAnalysisResults" "org.allbinary.media.image.analysis")

