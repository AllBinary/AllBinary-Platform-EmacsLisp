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
;;;; package org.allbinary.input.automation.module.game

(defclass MeteredGameObject (JObject)
  ((f_ratios :initform nil)
   (f_good :initform nil)
   (f_dropping :initform nil)
   (f_minX :initform nil)
   (f_maxX :initform nil)
   (f_y :initform nil)
   (f_size :initform nil)
   (f_RATIOS_LABEL :initform nil)
   (f_IS_GOOD_LABEL :initform nil)
   (f_IS_DROPPPING_LABEL :initform nil)))

(JR.registerInterfaces (quote MeteredGameObject) (quote (MeteredGameObjectInterface )))

    
(defun MeteredGameObject.jnew_4 (l_bufferedImage l_minX l_maxX l_y)
  (let ((this (make-instance 'MeteredGameObject)))
    (MeteredGameObject.jinit_4 this l_bufferedImage l_minX l_maxX l_y)
    this))

(defun MeteredGameObject.jinit_4 (this l_bufferedImage l_minX l_maxX l_y)
    
    (setf (slot-value this 'f_good) nil)
    (setf (slot-value this 'f_dropping) nil)
    
    
    
    
    (setf (slot-value this 'f_RATIOS_LABEL) "Ratios: ")
    (setf (slot-value this 'f_IS_GOOD_LABEL) "isGood: ")
    (setf (slot-value this 'f_IS_DROPPPING_LABEL) "isDropping: ")
  (let (l_nominator l_index)
    (cl-block jreturn
        (jm_setRatios_1 this (JR.newArray nil (length l_bufferedImage)))
        (jm_setMinX_1 this l_minX)
        (jm_setMaxX_1 this l_maxX)
        (jm_setY_1 this l_y)
        (jm_setSize_1 this (JR.i32 (- l_maxX l_minX)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImage))
                (cl-block jcontinue
            (setf l_nominator (GraphicsAnalysisUtil.jm_getNominator_4 (aref l_bufferedImage l_index) (jm_getMinX_0 this) (jm_getMaxX_0 this) (jm_getY_0 this)))
            (setf (aref (jm_getRatios_0 this) l_index) (/ l_nominator (jm_getSize_0 this))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (> (jm_doubleValue_0 (aref (jm_getRatios_0 this) (JR.i32 (- (length l_bufferedImage) 1)))) (float 0.93))
            (progn
            (jm_setGood_1 this t))
            (progn
            (jm_setGood_1 this nil)))
        (if (< (jm_doubleValue_0 (aref (jm_getRatios_0 this) (JR.i32 (- (length l_bufferedImage) 1)))) (jm_doubleValue_0 (aref (jm_getRatios_0 this) 0)))
            (progn
            (jm_setDropping_1 this t))
            (progn
            (jm_setDropping_1 this nil)))))
  this)

    
(unless (fboundp 'jm_isGood_0) (cl-defgeneric jm_isGood_0 (this)))
(cl-defmethod jm_isGood_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_good)))))

    
(unless (fboundp 'jm_setGood_1) (cl-defgeneric jm_setGood_1 (this p1)))
(cl-defmethod jm_setGood_1 ((this MeteredGameObject) l_good)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_good) l_good))))

    
(unless (fboundp 'jm_isDropping_0) (cl-defgeneric jm_isDropping_0 (this)))
(cl-defmethod jm_isDropping_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dropping)))))

    
(unless (fboundp 'jm_setDropping_1) (cl-defgeneric jm_setDropping_1 (this p1)))
(cl-defmethod jm_setDropping_1 ((this MeteredGameObject) l_dropping)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dropping) l_dropping))))

    
(unless (fboundp 'jm_getRatios_0) (cl-defgeneric jm_getRatios_0 (this)))
(cl-defmethod jm_getRatios_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ratios)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MeteredGameObject))
  (let (l_stringBuffer l_commonSeps l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_RATIOS_LABEL))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (jm_getRatios_0 this)))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (JR.toString (aref (jm_getRatios_0 this) l_index)))
            (if (< l_index (JR.i32 (- (length (jm_getRatios_0 this)) 1)))
                (progn
                (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS_GOOD_LABEL))
        (jm_appendboolean_1 l_stringBuffer (jm_isGood_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS_DROPPPING_LABEL))
        (jm_appendboolean_1 l_stringBuffer (jm_isDropping_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_setRatios_1) (cl-defgeneric jm_setRatios_1 (this p1)))
(cl-defmethod jm_setRatios_1 ((this MeteredGameObject) l_ratios)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ratios) l_ratios))))

    
(unless (fboundp 'jm_getMinX_0) (cl-defgeneric jm_getMinX_0 (this)))
(cl-defmethod jm_getMinX_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minX)))))

    
(unless (fboundp 'jm_setMinX_1) (cl-defgeneric jm_setMinX_1 (this p1)))
(cl-defmethod jm_setMinX_1 ((this MeteredGameObject) l_minX)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minX) l_minX))))

    
(unless (fboundp 'jm_getMaxX_0) (cl-defgeneric jm_getMaxX_0 (this)))
(cl-defmethod jm_getMaxX_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxX)))))

    
(unless (fboundp 'jm_setMaxX_1) (cl-defgeneric jm_setMaxX_1 (this p1)))
(cl-defmethod jm_setMaxX_1 ((this MeteredGameObject) l_maxX)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxX) l_maxX))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_setY_1) (cl-defgeneric jm_setY_1 (this p1)))
(cl-defmethod jm_setY_1 ((this MeteredGameObject) l_y)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_y) l_y))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this MeteredGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_size)))))

    
(unless (fboundp 'jm_setSize_1) (cl-defgeneric jm_setSize_1 (this p1)))
(cl-defmethod jm_setSize_1 ((this MeteredGameObject) l_size)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_size) l_size))))
(JR.inheritStatics "MeteredGameObject" "MeteredGameObjectInterface")


(JR.classPackage "MeteredGameObject" "org.allbinary.input.automation.module.game")

