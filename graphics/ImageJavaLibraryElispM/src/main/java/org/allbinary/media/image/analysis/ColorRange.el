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

(defclass ColorRange (JObject)
  ((f_minRed :initform 0)
   (f_maxRed :initform 0)
   (f_minGreen :initform 0)
   (f_maxGreen :initform 0)
   (f_minBlue :initform 0)
   (f_maxBlue :initform 0)))

(JR.registerInterfaces (quote ColorRange) (quote (ColorRangeInterface )))

    
(defun ColorRange.jnew_0 ()
  (let ((this (make-instance 'ColorRange)))
    (ColorRange.jinit_0 this)
    this))

(defun ColorRange.jinit_0 (this)
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minRed) 0)
        (setf (JR.lexicalField this 'f_maxRed) 0)
        (setf (JR.lexicalField this 'f_minGreen) 0)
        (setf (JR.lexicalField this 'f_maxGreen) 0)
        (setf (JR.lexicalField this 'f_minBlue) 0)
        (setf (JR.lexicalField this 'f_maxBlue) 0)))
  this)

    
(unless (fboundp 'jm_getMinRed_0) (cl-defgeneric jm_getMinRed_0 (this)))
(cl-defmethod jm_getMinRed_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minRed)))))

    
(unless (fboundp 'jm_setMinRed_1) (cl-defgeneric jm_setMinRed_1 (this p1)))
(cl-defmethod jm_setMinRed_1 ((this ColorRange) l_minRed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minRed) l_minRed))))

    
(unless (fboundp 'jm_getMaxRed_0) (cl-defgeneric jm_getMaxRed_0 (this)))
(cl-defmethod jm_getMaxRed_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxRed)))))

    
(unless (fboundp 'jm_setMaxRed_1) (cl-defgeneric jm_setMaxRed_1 (this p1)))
(cl-defmethod jm_setMaxRed_1 ((this ColorRange) l_maxRed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxRed) l_maxRed))))

    
(unless (fboundp 'jm_getMinGreen_0) (cl-defgeneric jm_getMinGreen_0 (this)))
(cl-defmethod jm_getMinGreen_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minGreen)))))

    
(unless (fboundp 'jm_setMinGreen_1) (cl-defgeneric jm_setMinGreen_1 (this p1)))
(cl-defmethod jm_setMinGreen_1 ((this ColorRange) l_minGreen)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minGreen) l_minGreen))))

    
(unless (fboundp 'jm_getMaxGreen_0) (cl-defgeneric jm_getMaxGreen_0 (this)))
(cl-defmethod jm_getMaxGreen_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxGreen)))))

    
(unless (fboundp 'jm_setMaxGreen_1) (cl-defgeneric jm_setMaxGreen_1 (this p1)))
(cl-defmethod jm_setMaxGreen_1 ((this ColorRange) l_maxGreen)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxGreen) l_maxGreen))))

    
(unless (fboundp 'jm_getMinBlue_0) (cl-defgeneric jm_getMinBlue_0 (this)))
(cl-defmethod jm_getMinBlue_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minBlue)))))

    
(unless (fboundp 'jm_setMinBlue_1) (cl-defgeneric jm_setMinBlue_1 (this p1)))
(cl-defmethod jm_setMinBlue_1 ((this ColorRange) l_minBlue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minBlue) l_minBlue))))

    
(unless (fboundp 'jm_getMaxBlue_0) (cl-defgeneric jm_getMaxBlue_0 (this)))
(cl-defmethod jm_getMaxBlue_0 ((this ColorRange))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxBlue)))))

    
(unless (fboundp 'jm_setMaxBlue_1) (cl-defgeneric jm_setMaxBlue_1 (this p1)))
(cl-defmethod jm_setMaxBlue_1 ((this ColorRange) l_maxBlue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxBlue) l_maxBlue))))

    
(unless (fboundp 'jm_isInRange_1) (cl-defgeneric jm_isInRange_1 (this p1)))
(cl-defmethod jm_isInRange_1 ((this ColorRange) l_color)
  (let ()
    (cl-block jreturn
        (if (and (and (and (and (and (>= (jm_getRed_0 l_color) (jm_getMinRed_0 this)) (<= (jm_getRed_0 l_color) (jm_getMaxRed_0 this))) (>= (jm_getGreen_0 l_color) (jm_getMinGreen_0 this))) (<= (jm_getGreen_0 l_color) (jm_getMaxGreen_0 this))) (>= (jm_getBlue_0 l_color) (jm_getMinBlue_0 this))) (<= (jm_getBlue_0 l_color) (jm_getMaxBlue_0 this)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ColorRange))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "getMinRed(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMinRed_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getMaxRed(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMaxRed_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getMinGreen(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMinGreen_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getMaxGreen(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMaxGreen_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getMinBlue(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMinGreen_0 this))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer "getMaxBlue(): ")
        (jm_appendint_1 l_stringBuffer (jm_getMaxBlue_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "ColorRange" "ColorRangeInterface")


(JR.classPackage "ColorRange" "org.allbinary.media.image.analysis")

