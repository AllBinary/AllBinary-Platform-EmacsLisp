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

(defclass CurrentlyPressedTouchButtonSingletonDebug (CurrentlyPressedTouchButtonSingleton)
  ((f_string :initform nil)
   (f_listString :initform nil)
   (f_appendText :initform nil)
   (f_PRESSED_AND_FIRED :initform nil)
   (f_PRESSED_AND_NOT_FIRED :initform nil)
   (f_ASSOCIATED_RELEASED_AND_FIRED :initform nil)
   (f_RELEASED_AND_FIRED :initform nil)
   (f_RELEASED_AND_FIRED_2 :initform nil)
   (f_RELEASED_AND_NOT_FIRED :initform nil)))

(defvar CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC :jnone)
(defun CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC ()
  (when (eq CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC :jnone) (setq CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC nil) (setq CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC (CurrentlyPressedTouchButtonSingletonDebug.jnew_0)))
  CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC)
(defun CurrentlyPressedTouchButtonSingletonDebug.jset_instanceC (value) (setq CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC value))
(gv-define-simple-setter CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC CurrentlyPressedTouchButtonSingletonDebug.jset_instanceC)

(defun CurrentlyPressedTouchButtonSingletonDebug.jnew_0 ()
  (let ((this (make-instance 'CurrentlyPressedTouchButtonSingletonDebug)))
    (CurrentlyPressedTouchButtonSingletonDebug.jinit_0 this)
    this))

(defun CurrentlyPressedTouchButtonSingletonDebug.jinit_0 (this)
  (JR.superInit "CurrentlyPressedTouchButtonSingleton" 0 this)
    (setf (slot-value this 'f_string) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_listString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_appendText) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_PRESSED_AND_FIRED) "pressed & fired")
    (setf (slot-value this 'f_PRESSED_AND_NOT_FIRED) "pressed in button but not fired")
    (setf (slot-value this 'f_ASSOCIATED_RELEASED_AND_FIRED) "assoc. rel & fired")
    (setf (slot-value this 'f_RELEASED_AND_FIRED) "rel & fired 1")
    (setf (slot-value this 'f_RELEASED_AND_FIRED_2) "rel & fired 2")
    (setf (slot-value this 'f_RELEASED_AND_NOT_FIRED) "rel & not fired")
  this)

    
(defun CurrentlyPressedTouchButtonSingletonDebug.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC)))))

    
(unless (fboundp 'jm_appendTouchButtonInput_2) (cl-defgeneric jm_appendTouchButtonInput_2 (this p1 p2)))
(cl-defmethod jm_appendTouchButtonInput_2 ((this CurrentlyPressedTouchButtonSingletonDebug) l_append l_touchButtonInput)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_toString_0 l_touchButtonInput))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer l_append)
        (setf (JR.lexicalField this 'f_appendText) (jm_toString_0 l_stringBuffer))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText)))))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_append)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_appendText) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_appendText)) l_append)))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText)))))))

    
(unless (fboundp 'jm_clearLog_2) (cl-defgeneric jm_clearLog_2 (this p1 p2)))
(cl-defmethod jm_clearLog_2 ((this CurrentlyPressedTouchButtonSingletonDebug) l_x l_y)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_appendText) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (GPoint.jm_toStringStatic_3 l_x l_y 0)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText)))))))

    
(unless (fboundp 'jm_releaseAndNotFired_0) (cl-defgeneric jm_releaseAndNotFired_0 (this)))
(cl-defmethod jm_releaseAndNotFired_0 ((this CurrentlyPressedTouchButtonSingletonDebug))
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.lexicalField this 'f_RELEASED_AND_NOT_FIRED)))))

    
(unless (fboundp 'jm_releaseAndFired_1) (cl-defgeneric jm_releaseAndFired_1 (this p1)))
(cl-defmethod jm_releaseAndFired_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_appendTouchButtonInput_2 this (JR.lexicalField this 'f_RELEASED_AND_FIRED) l_touchButtonInput))))

    
(unless (fboundp 'jm_releaseAndFired2_1) (cl-defgeneric jm_releaseAndFired2_1 (this p1)))
(cl-defmethod jm_releaseAndFired2_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_appendTouchButtonInput_2 this (JR.lexicalField this 'f_RELEASED_AND_FIRED_2) l_touchButtonInput))))

    
(unless (fboundp 'jm_releaseAndFiredAssociated_1) (cl-defgeneric jm_releaseAndFiredAssociated_1 (this p1)))
(cl-defmethod jm_releaseAndFiredAssociated_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_appendTouchButtonInput_2 this (JR.lexicalField this 'f_ASSOCIATED_RELEASED_AND_FIRED) l_touchButtonInput))))

    
(unless (fboundp 'jm_pressedAndFired_1) (cl-defgeneric jm_pressedAndFired_1 (this p1)))
(cl-defmethod jm_pressedAndFired_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_appendTouchButtonInput_2 this (JR.lexicalField this 'f_PRESSED_AND_FIRED) l_touchButtonInput))))

    
(unless (fboundp 'jm_pressedAndNotFired_1) (cl-defgeneric jm_pressedAndNotFired_1 (this p1)))
(cl-defmethod jm_pressedAndNotFired_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (jm_appendTouchButtonInput_2 this (JR.lexicalField this 'f_PRESSED_AND_NOT_FIRED) l_touchButtonInput))))

    
(unless (fboundp 'jm_removeAt_1) (cl-defgeneric jm_removeAt_1 (this p1)))
(cl-defmethod jm_removeAt_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_index)
  (let (l_touchButtonInput)
    (cl-block jreturn
        (setf l_touchButtonInput (JR.superCall (quote CurrentlyPressedTouchButtonSingleton) (function jm_removeAt_1) this l_index))
        (setf (JR.lexicalField this 'f_listString) (JR.toString (JR.lexicalField this 'f_list)))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText))))
        (cl-return-from jreturn l_touchButtonInput))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (if (or (and l_touchButtonInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'TouchButtonInput) (not (JR.instanceOf l_touchButtonInput 'TouchButtonInput)))) (cl-call-next-method)
  (let (l_isRemoved)
    (cl-block jreturn
        (setf l_isRemoved (JR.superCall (quote CurrentlyPressedTouchButtonSingleton) (function jm_remove_1) this l_touchButtonInput))
        (setf (JR.lexicalField this 'f_listString) (JR.toString (JR.lexicalField this 'f_list)))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText))))
        (cl-return-from jreturn l_isRemoved)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this CurrentlyPressedTouchButtonSingletonDebug) l_touchButtonInput)
  (if (or (and l_touchButtonInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'TouchButtonInput) (not (JR.instanceOf l_touchButtonInput 'TouchButtonInput)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CurrentlyPressedTouchButtonSingleton) (function jm_add_1) this l_touchButtonInput)
        (setf (JR.lexicalField this 'f_listString) (JR.toString (JR.lexicalField this 'f_list)))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_listString)) (JR.lexicalField this 'f_appendText))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CurrentlyPressedTouchButtonSingletonDebug))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_string)))))
(JR.inheritStatics "CurrentlyPressedTouchButtonSingletonDebug" "CurrentlyPressedTouchButtonSingleton")


(JR.classPackage "CurrentlyPressedTouchButtonSingletonDebug" "org.allbinary.input.motion.button")

