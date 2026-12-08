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
;;;; package org.allbinary.input.motion.button

(defclass TouchScreenFactory (JObject)
  ((f_logUtil :initform nil)
   (f_touch :initform nil)
   (f_multiTouch :initform nil)
   (f_multiTouchDistinct :initform nil)
   (f_touchScreenType :initform nil)))

(defvar TouchScreenFactory.jcell_SINGLETON :jnone)
(defun TouchScreenFactory.jstatic_SINGLETON ()
  (when (eq TouchScreenFactory.jcell_SINGLETON :jnone) (setq TouchScreenFactory.jcell_SINGLETON nil) (setq TouchScreenFactory.jcell_SINGLETON (TouchScreenFactory.jnew_0)))
  TouchScreenFactory.jcell_SINGLETON)
(defun TouchScreenFactory.jset_SINGLETON (value) (setq TouchScreenFactory.jcell_SINGLETON value))
(gv-define-simple-setter TouchScreenFactory.jstatic_SINGLETON TouchScreenFactory.jset_SINGLETON)

    
(defun TouchScreenFactory.jnew_0 ()
  (let ((this (make-instance 'TouchScreenFactory)))
    (TouchScreenFactory.jinit_0 this)
    this))

(defun TouchScreenFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_touchScreenType) (slot-value (TouchScreenTypesFactory.jm_getInstance_0) 'f_NOTOUCH))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setTouch_1 this t)
            (jm_setMultiTouch_1 this nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) (TouchScreenFactory.jstatic_SINGLETON) (slot-value l_commonStrings 'f_GET_INSTANCE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun TouchScreenFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchScreenFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_setMultiTouch_1) (cl-defgeneric jm_setMultiTouch_1 (this p1)))
(cl-defmethod jm_setMultiTouch_1 ((this TouchScreenFactory) l_multiTouch)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_multiTouch) l_multiTouch))))

    
(unless (fboundp 'jm_isMultiTouch_0) (cl-defgeneric jm_isMultiTouch_0 (this)))
(cl-defmethod jm_isMultiTouch_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_multiTouch)))))

    
(unless (fboundp 'jm_setTouch_1) (cl-defgeneric jm_setTouch_1 (this p1)))
(cl-defmethod jm_setTouch_1 ((this TouchScreenFactory) l_touch)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touch) l_touch))))

    
(unless (fboundp 'jm_isTouch_0) (cl-defgeneric jm_isTouch_0 (this)))
(cl-defmethod jm_isTouch_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touch)))))

    
(unless (fboundp 'jm_setMultiTouchDistinct_1) (cl-defgeneric jm_setMultiTouchDistinct_1 (this p1)))
(cl-defmethod jm_setMultiTouchDistinct_1 ((this TouchScreenFactory) l_multiTouchDistinct)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_multiTouchDistinct) l_multiTouchDistinct))))

    
(unless (fboundp 'jm_isMultiTouchDistinct_0) (cl-defgeneric jm_isMultiTouchDistinct_0 (this)))
(cl-defmethod jm_isMultiTouchDistinct_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_multiTouchDistinct)))))

    
(unless (fboundp 'jm_setTouchScreenType_1) (cl-defgeneric jm_setTouchScreenType_1 (this p1)))
(cl-defmethod jm_setTouchScreenType_1 ((this TouchScreenFactory) l_touchScreenType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchScreenType) l_touchScreenType))))

    
(unless (fboundp 'jm_getTouchScreenType_0) (cl-defgeneric jm_getTouchScreenType_0 (this)))
(cl-defmethod jm_getTouchScreenType_0 ((this TouchScreenFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touchScreenType)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TouchScreenFactory))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "TouchScreen: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isTouch_0 this))
        (jm_append_1 l_stringBuffer " MultiTouch: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isMultiTouch_0 this))
        (jm_append_1 l_stringBuffer " Distinct MultiTouch: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isMultiTouchDistinct_0 this))
        (jm_append_1 l_stringBuffer " TouchScreenType: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getTouchScreenType_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "TouchScreenFactory" "org.allbinary.input.motion.button")

