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

(defclass TouchButtonsPaintableComposite (ProcessPaintable)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputMappingInterface :initform nil)
   (f_touchButtonsPaintable :initform nil)
   (f_timeHelper :initform nil)
   (f_released :initform nil)
   (f_METHOD_NAME :initform nil)
   (f_RELEASE :initform nil)
   (f_FAST_REPEAT :initform nil)
   (f_IGNORE :initform nil)))

(JR.registerInterfaces (quote TouchButtonsPaintableComposite) (quote (CompleteMotionGestureInputEventListenerInterface )))

    
(defun TouchButtonsPaintableComposite.jnew_2 (l_inputMappingInterface l_basicColor)
  (let ((this (make-instance 'TouchButtonsPaintableComposite)))
    (TouchButtonsPaintableComposite.jinit_2 this l_inputMappingInterface l_basicColor)
    this))

(defun TouchButtonsPaintableComposite.jinit_2 (this l_inputMappingInterface l_basicColor)
  (JR.superInit "ProcessPaintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_timeHelper) (TimeDelayHelper.jnew_1 250))
    (setf (slot-value this 'f_released) t)
    (setf (slot-value this 'f_METHOD_NAME) "onCompleteMotionGestureInputEvent")
    (setf (slot-value this 'f_RELEASE) "Ignoring: MotionGestureInput Release")
    (setf (slot-value this 'f_FAST_REPEAT) "Ignoring: MotionGestureInput Repeated To Quickly")
    (setf (slot-value this 'f_IGNORE) "Ignoring: Until Released")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputMappingInterface) l_inputMappingInterface)
        (jm_addListenerInterface_1 (CompleteMotionGestureInputEventHandler.jm_getInstance_0) this)
        (setf (JR.lexicalField this 'f_touchButtonsPaintable) (TouchButtonsMappingPaintable.jnew_1 l_basicColor))))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this TouchButtonsPaintableComposite) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onCompleteMotionGestureInputEvent_1) (cl-defgeneric jm_onCompleteMotionGestureInputEvent_1 (this p1)))
(cl-defmethod jm_onCompleteMotionGestureInputEvent_1 ((this TouchButtonsPaintableComposite) l_completeMotionGestureInputEvent)
  (let (l_touchMotionGestureFactory l_gameKeyCompleteMotionGestureInputEvent l_gameKey l_motionGestureInput)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onCompleteMotionGestureInputEvent")
            (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
            (setf l_gameKeyCompleteMotionGestureInputEvent l_completeMotionGestureInputEvent)
            (setf l_gameKey (jm_getGameKey_0 l_gameKeyCompleteMotionGestureInputEvent))
            (setf l_motionGestureInput (jm_getMotionGestureInput_0 l_completeMotionGestureInputEvent))
            (if (eq l_motionGestureInput (slot-value l_touchMotionGestureFactory 'f_RELEASED))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_RELEASE) this (JR.lexicalField this 'f_METHOD_NAME))
                (setf (JR.lexicalField this 'f_released) t)
                (cl-return-from jreturn)))
            (if (and (eq l_motionGestureInput (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION)) (not (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeHelper))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_FAST_REPEAT) this (JR.lexicalField this 'f_METHOD_NAME))
                (cl-return-from jreturn)))
            (if (not (JR.lexicalField this 'f_released))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_IGNORE) this (JR.lexicalField this 'f_METHOD_NAME))
                (cl-return-from jreturn)))
            (setf (JR.lexicalField this 'f_released) nil)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "GameKey: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_gameKey)) " MotionGestureInput: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_motionGestureInput))) this (JR.lexicalField this 'f_METHOD_NAME))
            (jm_processInputMapping_2 (JR.lexicalField this 'f_inputMappingInterface) l_gameKey l_motionGestureInput)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this TouchButtonsPaintableComposite))
  (let ()
    (cl-block jreturn
        (jm_removeListener_1 (CompleteMotionGestureInputEventHandler.jm_getInstance_0) this))))
(JR.inheritStatics "TouchButtonsPaintableComposite" "ProcessPaintable")
(JR.inheritStatics "TouchButtonsPaintableComposite" "CompleteMotionGestureInputEventListenerInterface")


(JR.classPackage "TouchButtonsPaintableComposite" "org.allbinary.input.motion.button")

