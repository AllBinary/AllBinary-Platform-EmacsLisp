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
;;;; package org.allbinary.game.ag.layer.hud.basic

(defclass PlayerGameNotificationHud (GameNotificationHud)
  ((f_gameTickTimeDelayHelper :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_displayInfo :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_circularIndexUtil :initform nil)
   (f_gameNotification :initform nil)
   (f_permanentGameNotification :initform nil)
   (f_setAndRemoveProcessor :initform nil)
   (f_nextUnremoveableProcessor :initform nil)
   (f_processor :initform nil)
   (f_PERMANENT_GAME_NOTIFICATION :initform nil)
   (f_lastString :initform nil)
   (f_string :initform nil)
   (f_point :initform nil)
   (f_width :initform 0)))

(JR.registerInterfaces (quote PlayerGameNotificationHud) (quote (UpdateMyFontInterface )))

    
(defun PlayerGameNotificationHud.jnew_4 (l_location l_direction l_bufferZone l_basicColor)
  (let ((this (make-instance 'PlayerGameNotificationHud)))
    (PlayerGameNotificationHud.jinit_4 this l_location l_direction l_bufferZone l_basicColor)
    this))

(defun PlayerGameNotificationHud.jinit_4 (this l_location l_direction l_bufferZone l_basicColor)
  (let (l_gameNotificationEventHandler)
    (cl-block jreturn
        (progn (JR.superInit "GameNotificationHud" 4 this l_location l_direction l_bufferZone l_basicColor)
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 0))
    
    (setf (slot-value this 'f_gameNotification) (GameNotification.jnew_0))
    (setf (slot-value this 'f_permanentGameNotification) (GameNotification.jnew_0))
    (setf (slot-value this 'f_setAndRemoveProcessor) (SetAndRemoveProcessor.jnew_1 this))
    (setf (slot-value this 'f_nextUnremoveableProcessor) (NextUnremoveableProcessor.jnew_1 this))
    (setf (slot-value this 'f_processor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_PERMANENT_GAME_NOTIFICATION) "Permanent Game Notification: ")
    (setf (slot-value this 'f_lastString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_string) (JR.lexicalField this 'f_EMPTY_STRING))
    (setf (slot-value this 'f_point) (CustomGPoint.jstatic_NULL_CUSTOM_POINT))
     nil)
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 0))
        (setf l_gameNotificationEventHandler (GameNotificationEventHandler.jm_getInstance_0))
        (jm_removeAllListeners_0 l_gameNotificationEventHandler)
        (jm_addListenerInterface_1 l_gameNotificationEventHandler this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this PlayerGameNotificationHud) l_graphics)
  (let (l_font l_logUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote GameNotificationHud) (function jm_updateMeasurement_1) this l_graphics)
            (setf l_font (jm_getFont_0 l_graphics))
            (setf (JR.lexicalField this 'f_width) (jm_stringWidth_1 l_font (JR.lexicalField this 'f_string)))
            (jm_process_0 (JR.lexicalField this 'f_processor))
            (setf (JR.lexicalField this 'f_processor) (Processor.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getPoint_2) (cl-defgeneric jm_getPoint_2 (this p1 p2)))
(cl-defmethod jm_getPoint_2 ((this PlayerGameNotificationHud) l_x l_y)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) (CustomGPoint.jm_getInstance3_2 0 0))
        (jm_setX_1 (JR.lexicalField this 'f_point) l_x)
        (jm_setY_1 (JR.lexicalField this 'f_point) l_y)
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_add_4) (cl-defgeneric jm_add_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_add_4 ((this PlayerGameNotificationHud) l_string l_seconds l_basicColor l_permanent)
  (if (or (and l_seconds (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_seconds 'Integer))) (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor))) (and l_permanent (with-no-warnings (cl-next-method-p)) (cl-find-class 'Boolean) (not (JR.instanceOf l_permanent 'Boolean)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_booleanValue_0 l_permanent)
            (progn
            (if (not (eq (JR.lexicalField this 'f_lastString) l_string))
                (progn
                (setf (JR.lexicalField this 'f_lastString) l_string)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_PERMANENT_GAME_NOTIFICATION)) l_string)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD))))
            (jm_add_3 (JR.lexicalField this 'f_permanentGameNotification) l_string l_seconds l_basicColor)
            (jm_setSize_1 (JR.lexicalField this 'f_circularIndexUtil) (jm_getSize_0 (JR.lexicalField this 'f_permanentGameNotification))))
            (progn
            (jm_add_3 (JR.lexicalField this 'f_gameNotification) l_string l_seconds l_basicColor)))))))

    
(unless (fboundp 'jm_processTick_0) (cl-defgeneric jm_processTick_0 (this)))
(cl-defmethod jm_processTick_0 ((this PlayerGameNotificationHud))
  (let (l_gameAdState)
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (setf l_gameAdState (jm_getCurrentInstance_0 (GameAdStateFactory.jm_getInstance_0)))
            (if (jm_isShowingAtLocation_1 l_gameAdState (jm_getLocation_0 this))
                (progn
                (setf (JR.lexicalField this 'f_offsetY) (JR.i32 (- 54))))
                (progn
                (setf (JR.lexicalField this 'f_offsetY) 0)))
            (if (> (jm_getSize_0 (JR.lexicalField this 'f_gameNotification)) 0)
                (progn
                (jm_setAndRemove_0 this))
                (if (> (jm_getSize_0 (JR.lexicalField this 'f_permanentGameNotification)) 0)
                (progn
                (jm_setNextUnremoveable_0 this))
                (progn
                (setf (JR.lexicalField this 'f_string) (JR.lexicalField this 'f_EMPTY_STRING))))))))))

    
(unless (fboundp 'jm_setAndRemove_0) (cl-defgeneric jm_setAndRemove_0 (this)))
(cl-defmethod jm_setAndRemove_0 ((this PlayerGameNotificationHud))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_string) (jm_removeAt_1 (slot-value (JR.lexicalField this 'f_gameNotification) 'f_stringList) 0))
        (setf (JR.lexicalField this 'f_processor) (JR.lexicalField this 'f_setAndRemoveProcessor)))))

    
(unless (fboundp 'jm_setAndRemoveProcess_0) (cl-defgeneric jm_setAndRemoveProcess_0 (this)))
(cl-defmethod jm_setAndRemoveProcess_0 ((this PlayerGameNotificationHud))
  (let (l_time l_iTime)
    (cl-block jreturn
        (jm_setX_1 this (ash (JR.i32 (- (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_width))) (- (logand 1 31))))
        (jm_setX_1 (JR.lexicalField this 'f_point) (jm_getX_0 this))
        (jm_setY_1 (JR.lexicalField this 'f_point) (jm_getY_0 this))
        (setf l_time (jm_removeAt_1 (slot-value (JR.lexicalField this 'f_gameNotification) 'f_timeList) 0))
        (setf l_iTime (JR.i32 (* (jm_intValue_0 l_time) 1000)))
        (if (= l_iTime 0)
            (progn
            (setf l_iTime 500)))
        (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) l_iTime)
        (jm_setBasicColorP_1 this (jm_removeAt_1 (slot-value (JR.lexicalField this 'f_gameNotification) 'f_colorList) 0)))))

    
(unless (fboundp 'jm_setNextUnremoveable_0) (cl-defgeneric jm_setNextUnremoveable_0 (this)))
(cl-defmethod jm_setNextUnremoveable_0 ((this PlayerGameNotificationHud))
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (setf (JR.lexicalField this 'f_string) (aref (slot-value (slot-value (JR.lexicalField this 'f_permanentGameNotification) 'f_stringList) 'f_objectArray) l_index))
        (setf (JR.lexicalField this 'f_processor) (JR.lexicalField this 'f_nextUnremoveableProcessor)))))

    
(unless (fboundp 'jm_setNextUnremoveableProcess_0) (cl-defgeneric jm_setNextUnremoveableProcess_0 (this)))
(cl-defmethod jm_setNextUnremoveableProcess_0 ((this PlayerGameNotificationHud))
  (let (l_index l_time)
    (cl-block jreturn
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setX_1 this (ash (JR.i32 (- (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_width))) (- (logand 1 31))))
        (jm_setX_1 (JR.lexicalField this 'f_point) (jm_getX_0 this))
        (jm_setY_1 (JR.lexicalField this 'f_point) (jm_getY_0 this))
        (setf l_time (aref (slot-value (slot-value (JR.lexicalField this 'f_permanentGameNotification) 'f_timeList) 'f_objectArray) l_index))
        (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) (JR.i32 (* (jm_intValue_0 l_time) 1000)))
        (jm_setBasicColorP_1 this (aref (slot-value (slot-value (JR.lexicalField this 'f_permanentGameNotification) 'f_colorList) 'f_objectArray) l_index))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this PlayerGameNotificationHud))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_gameNotification))
        (jm_clear_0 (JR.lexicalField this 'f_permanentGameNotification)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PlayerGameNotificationHud) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (JR.superCall (quote GameNotificationHud) (function jm_paintString_2) this l_graphics (JR.lexicalField this 'f_string))))))
(JR.inheritStatics "PlayerGameNotificationHud" "GameNotificationHud")
(JR.inheritStatics "PlayerGameNotificationHud" "UpdateMyFontInterface")


(JR.classPackage "PlayerGameNotificationHud" "org.allbinary.game.ag.layer.hud.basic")

