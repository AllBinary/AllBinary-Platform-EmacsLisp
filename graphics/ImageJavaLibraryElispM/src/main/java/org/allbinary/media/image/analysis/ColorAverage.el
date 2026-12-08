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

(defclass ColorAverage (JObject)
  ((f_avgRed :initform 0.0)
   (f_avgGreen :initform 0.0)
   (f_avgBlue :initform 0.0)))

    
(defun ColorAverage.jnew_0 ()
  (let ((this (make-instance 'ColorAverage)))
    (ColorAverage.jinit_0 this)
    this))

(defun ColorAverage.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setAvgRed_1 this 0)
        (jm_setAvgGreen_1 this 0)
        (jm_setAvgBlue_1 this 0)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ColorAverage))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "getAvgRed(): ")
        (jm_appendfloat_1 l_stringBuffer (jm_getAvgRed_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getAvgRed(): ")
        (jm_appendfloat_1 l_stringBuffer (jm_getAvgRed_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getAvgGreen(): ")
        (jm_appendfloat_1 l_stringBuffer (jm_getAvgGreen_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getAvgRed_0) (cl-defgeneric jm_getAvgRed_0 (this)))
(cl-defmethod jm_getAvgRed_0 ((this ColorAverage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_avgRed)))))

    
(unless (fboundp 'jm_setAvgRed_1) (cl-defgeneric jm_setAvgRed_1 (this p1)))
(cl-defmethod jm_setAvgRed_1 ((this ColorAverage) l_avgRed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_avgRed) l_avgRed))))

    
(unless (fboundp 'jm_getAvgGreen_0) (cl-defgeneric jm_getAvgGreen_0 (this)))
(cl-defmethod jm_getAvgGreen_0 ((this ColorAverage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_avgGreen)))))

    
(unless (fboundp 'jm_setAvgGreen_1) (cl-defgeneric jm_setAvgGreen_1 (this p1)))
(cl-defmethod jm_setAvgGreen_1 ((this ColorAverage) l_avgGreen)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_avgGreen) l_avgGreen))))

    
(unless (fboundp 'jm_getAvgBlue_0) (cl-defgeneric jm_getAvgBlue_0 (this)))
(cl-defmethod jm_getAvgBlue_0 ((this ColorAverage))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_avgBlue)))))

    
(unless (fboundp 'jm_setAvgBlue_1) (cl-defgeneric jm_setAvgBlue_1 (this p1)))
(cl-defmethod jm_setAvgBlue_1 ((this ColorAverage) l_avgBlue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_avgBlue) l_avgBlue))))


(JR.classPackage "ColorAverage" "org.allbinary.media.image.analysis")

