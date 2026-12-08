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

(defclass TouchButtonInput (Input)
  ((f_logUtil :initform nil)
   (f_gameKeyEventFactory :initform nil)
   (f_TOUCH_BUTTON_SOURCE_ID :initform 0)
   (f_gameKeyEvent :initform nil)))

(JR.registerInterfaces (quote TouchButtonInput) (quote (GameKeyEventSourceInterface )))

    
(defun TouchButtonInput.jnew_2 (l_id l_name)
  (let ((this (make-instance 'TouchButtonInput)))
    (TouchButtonInput.jinit_2 this l_id l_name)
    this))

(defun TouchButtonInput.jinit_2 (this l_id l_name)
  (let (l_inputFactory)
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_id l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    (setf (slot-value this 'f_TOUCH_BUTTON_SOURCE_ID) (slot-value (JR.lexicalField this 'f_gameKeyEventFactory) 'f_TOUCH_BUTTON_SOURCE_ID))
    (setf (slot-value this 'f_gameKeyEvent) (GameKeyEvent.jstatic_NONE)) nil)
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (jm_add_2 l_inputFactory (jm_getId_0 this) this)))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this TouchButtonInput) l_inputToGameKeyMapping)
  (let (l_gameKey l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstance_1 l_inputToGameKeyMapping (jm_getId_0 this)))
            (setf (JR.lexicalField this 'f_gameKeyEvent) (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_gameKey))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this TouchButtonInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_TOUCH_BUTTON_SOURCE_ID)))))

    
(unless (fboundp 'jm_getGameKeyEvent_0) (cl-defgeneric jm_getGameKeyEvent_0 (this)))
(cl-defmethod jm_getGameKeyEvent_0 ((this TouchButtonInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKeyEvent)))))
(JR.inheritStatics "TouchButtonInput" "Input")
(JR.inheritStatics "TouchButtonInput" "GameKeyEventSourceInterface")


(JR.classPackage "TouchButtonInput" "org.allbinary.input.motion.button")

