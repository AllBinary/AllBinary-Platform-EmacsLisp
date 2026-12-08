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
;;;; package org.allbinary.graphics.color

(defclass SmallBasicColorCacheFactory (JObject)
  ((f_SIZE :initform 0)
   (f_INDEX_TO_COLOR :initform nil)
   (f_BASIC_COLOR_ARRAY :initform nil)
   (f_colorIndex :initform 0)))

(defvar SmallBasicColorCacheFactory.jcell_instance :jnone)
(defun SmallBasicColorCacheFactory.jstatic_instance ()
  (when (eq SmallBasicColorCacheFactory.jcell_instance :jnone) (setq SmallBasicColorCacheFactory.jcell_instance nil) (setq SmallBasicColorCacheFactory.jcell_instance (SmallBasicColorCacheFactory.jnew_0)))
  SmallBasicColorCacheFactory.jcell_instance)
(defun SmallBasicColorCacheFactory.jset_instance (value) (setq SmallBasicColorCacheFactory.jcell_instance value))
(gv-define-simple-setter SmallBasicColorCacheFactory.jstatic_instance SmallBasicColorCacheFactory.jset_instance)

    
(defun SmallBasicColorCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SmallBasicColorCacheFactory.jstatic_instance)))))

    
(defun SmallBasicColorCacheFactory.jnew_0 ()
  (let ((this (make-instance 'SmallBasicColorCacheFactory)))
    (SmallBasicColorCacheFactory.jinit_0 this)
    this))

(defun SmallBasicColorCacheFactory.jinit_0 (this)
    (setf (slot-value this 'f_SIZE) 255)
    (setf (slot-value this 'f_INDEX_TO_COLOR) (JR.tagArray "I" (JR.newArray 0 (JR.lexicalField this 'f_SIZE))))
    (setf (slot-value this 'f_BASIC_COLOR_ARRAY) (JR.newArray nil (JR.lexicalField this 'f_SIZE)))
    (setf (slot-value this 'f_colorIndex) 0)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this SmallBasicColorCacheFactory) l_basicDefaultColor)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_BASIC_COLOR_ARRAY) (JR.lexicalField this 'f_colorIndex)) l_basicDefaultColor)
        (setf (aref (JR.lexicalField this 'f_INDEX_TO_COLOR) (JR.lexicalField this 'f_colorIndex)) (jm_intValue_0 l_basicDefaultColor))
        (setf (JR.lexicalField this 'f_colorIndex) (JR.i32 (+ (JR.lexicalField this 'f_colorIndex) 1))))))

    
(unless (fboundp 'jm_getAndOrCreate_1) (cl-defgeneric jm_getAndOrCreate_1 (this p1)))
(cl-defmethod jm_getAndOrCreate_1 ((this SmallBasicColorCacheFactory) l_colorAsInt)
  (let (l_basicColor l_index l_ALPHA_MASK)
    (cl-block jreturn
        (setf l_basicColor nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_SIZE))
                (cl-block jcontinue
            (if (= (aref (JR.lexicalField this 'f_INDEX_TO_COLOR) l_index) l_colorAsInt)
                (progn
                (cl-return-from jreturn (aref (JR.lexicalField this 'f_BASIC_COLOR_ARRAY) l_index)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_ALPHA_MASK (JR.i32 #xFF000000))
        (setf l_basicColor (jm_createInstanceAN_3 (BasicColorFactory.jm_getInstance_0) (logand l_colorAsInt l_ALPHA_MASK) (logand l_colorAsInt (JR.i32 #x00FFFFFF)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_add_1 this l_basicColor)
        (cl-return-from jreturn l_basicColor))))


(JR.classPackage "SmallBasicColorCacheFactory" "org.allbinary.graphics.color")

