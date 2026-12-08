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

(defclass ImageColorRangeResults (JObject)
  ((f_colorRangeInterface :initform nil)
   (f_matchingPixelsChecked :initform 0)
   (f_totalPixelsChecked :initform 0)))

    
(defun ImageColorRangeResults.jnew_0 ()
  (let ((this (make-instance 'ImageColorRangeResults)))
    (ImageColorRangeResults.jinit_0 this)
    this))

(defun ImageColorRangeResults.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setColorRangeInterface_1 this (ColorRange.jnew_0))))
  this)

    
(unless (fboundp 'jm_getColorRangeInterface_0) (cl-defgeneric jm_getColorRangeInterface_0 (this)))
(cl-defmethod jm_getColorRangeInterface_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorRangeInterface)))))

    
(unless (fboundp 'jm_setColorRangeInterface_1) (cl-defgeneric jm_setColorRangeInterface_1 (this p1)))
(cl-defmethod jm_setColorRangeInterface_1 ((this ImageColorRangeResults) l_colorRangeInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorRangeInterface) l_colorRangeInterface))))

    
(unless (fboundp 'jm_getMatchingPixelsChecked_0) (cl-defgeneric jm_getMatchingPixelsChecked_0 (this)))
(cl-defmethod jm_getMatchingPixelsChecked_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_matchingPixelsChecked)))))

    
(unless (fboundp 'jm_setMatchingPixelsChecked_1) (cl-defgeneric jm_setMatchingPixelsChecked_1 (this p1)))
(cl-defmethod jm_setMatchingPixelsChecked_1 ((this ImageColorRangeResults) l_matchingPixelsChecked)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_matchingPixelsChecked) l_matchingPixelsChecked))))

    
(unless (fboundp 'jm_addMatchingPixelsChecked_0) (cl-defgeneric jm_addMatchingPixelsChecked_0 (this)))
(cl-defmethod jm_addMatchingPixelsChecked_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_matchingPixelsChecked) (JR.i64 (+ (JR.lexicalField this 'f_matchingPixelsChecked) 1))))))

    
(unless (fboundp 'jm_getTotalPixelsChecked_0) (cl-defgeneric jm_getTotalPixelsChecked_0 (this)))
(cl-defmethod jm_getTotalPixelsChecked_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalPixelsChecked)))))

    
(unless (fboundp 'jm_addTotalPixelsChecked_0) (cl-defgeneric jm_addTotalPixelsChecked_0 (this)))
(cl-defmethod jm_addTotalPixelsChecked_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalPixelsChecked) (JR.i64 (+ (JR.lexicalField this 'f_totalPixelsChecked) 1))))))

    
(unless (fboundp 'jm_setTotalPixelsChecked_1) (cl-defgeneric jm_setTotalPixelsChecked_1 (this p1)))
(cl-defmethod jm_setTotalPixelsChecked_1 ((this ImageColorRangeResults) l_totalPixelsChecked)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalPixelsChecked) l_totalPixelsChecked))))

    
(unless (fboundp 'jm_getPercent_0) (cl-defgeneric jm_getPercent_0 (this)))
(cl-defmethod jm_getPercent_0 ((this ImageColorRangeResults))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (/ (float (jm_getMatchingPixelsChecked_0 this)) (float (jm_getTotalPixelsChecked_0 this)))))))


(JR.classPackage "ImageColorRangeResults" "org.allbinary.media.image.analysis")

