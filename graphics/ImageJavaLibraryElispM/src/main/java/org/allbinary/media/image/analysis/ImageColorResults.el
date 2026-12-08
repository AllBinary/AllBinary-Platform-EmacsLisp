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

(defclass ImageColorResults (JObject)
  ((f_colorRange :initform nil)
   (f_colorAverage :initform nil)))

    
(defun ImageColorResults.jnew_0 ()
  (let ((this (make-instance 'ImageColorResults)))
    (ImageColorResults.jinit_0 this)
    this))

(defun ImageColorResults.jinit_0 (this)
    
    
  (let ()
    (cl-block jreturn
        (jm_setColorRange_1 this (ColorRange.jnew_0))
        (jm_setMaxRed_1 (jm_getColorRange_0 this) (JR.i32 (- 1)))
        (jm_setMaxGreen_1 (jm_getColorRange_0 this) (JR.i32 (- 1)))
        (jm_setMaxBlue_1 (jm_getColorRange_0 this) (JR.i32 (- 1)))
        (jm_setMinRed_1 (jm_getColorRange_0 this) 256)
        (jm_setMinGreen_1 (jm_getColorRange_0 this) 256)
        (jm_setMinBlue_1 (jm_getColorRange_0 this) 256)
        (jm_setColorAverage_1 this (ColorAverage.jnew_0))))
  this)

    
(unless (fboundp 'jm_getColorRange_0) (cl-defgeneric jm_getColorRange_0 (this)))
(cl-defmethod jm_getColorRange_0 ((this ImageColorResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorRange)))))

    
(unless (fboundp 'jm_setColorRange_1) (cl-defgeneric jm_setColorRange_1 (this p1)))
(cl-defmethod jm_setColorRange_1 ((this ImageColorResults) l_colorRange)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorRange) l_colorRange))))

    
(unless (fboundp 'jm_getColorAverage_0) (cl-defgeneric jm_getColorAverage_0 (this)))
(cl-defmethod jm_getColorAverage_0 ((this ImageColorResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorAverage)))))

    
(unless (fboundp 'jm_setColorAverage_1) (cl-defgeneric jm_setColorAverage_1 (this p1)))
(cl-defmethod jm_setColorAverage_1 ((this ImageColorResults) l_colorAverage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAverage) l_colorAverage))))


(JR.classPackage "ImageColorResults" "org.allbinary.media.image.analysis")

