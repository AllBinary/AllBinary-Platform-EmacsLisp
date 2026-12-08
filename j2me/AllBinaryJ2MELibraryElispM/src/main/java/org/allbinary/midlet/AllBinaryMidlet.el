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
;;;; package org.allbinary.midlet

(defclass AllBinaryMidlet (MIDlet)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_SET_DISPLAY :initform nil)
   (f_SETTING_ :initform nil)
   (f__DISPLAY_ :initform nil)
   (f_SETTING_NO_TITLE :initform nil)
   (f_hashtable :initform nil)
   (f_midletDestroyed :initform nil)))

(JR.registerInterfaces (quote AllBinaryMidlet) (quote (CommandListener )))

(defvar AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET :jnone)
(defun AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET ()
  (when (eq AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET :jnone) (setq AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET nil) (setq AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET)
(defun AllBinaryMidlet.jset_NULL_ALLBINARY_MIDLET (value) (setq AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET value))
(gv-define-simple-setter AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET AllBinaryMidlet.jset_NULL_ALLBINARY_MIDLET)

    
(defun AllBinaryMidlet.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET) (AllBinaryMidlet.jnew_0))))
        (cl-return-from jreturn (AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET)))))

    
(defun AllBinaryMidlet.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMidlet)))
    (AllBinaryMidlet.jinit_0 this)
    this))

(defun AllBinaryMidlet.jinit_0 (this)
  (JR.superInit "MIDlet" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_SET_DISPLAY) "setDisplay")
    (setf (slot-value this 'f_SETTING_) "Setting: ")
    (setf (slot-value this 'f__DISPLAY_) " Display: ")
    (setf (slot-value this 'f_SETTING_NO_TITLE) "Setting: No Title, Display: ")
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this "AllBinaryMidlet::AllBinaryMidlet")))
  this)

    
(unless (fboundp 'jm_setDisplay_1) (cl-defgeneric jm_setDisplay_1 (this p1)))
(cl-defmethod jm_setDisplay_1 ((this AllBinaryMidlet) l_newDisplay)
  (let (l_title l_display)
    (cl-block jreturn
        (setf l_title (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (not (eq l_newDisplay (NullCanvas.jstatic_NULL_CANVAS)))
            (progn
            (setf l_title (jm_getTitle_0 l_newDisplay))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_SETTING_)) l_title) (JR.lexicalField this 'f__DISPLAY_)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_newDisplay))) this (JR.lexicalField this 'f_SET_DISPLAY))))
        (setf l_display (jm_getDisplay_0 this))
        (jm_setCurrent_1 l_display l_newDisplay))))

    
(unless (fboundp 'jm_getDisplay_0) (cl-defgeneric jm_getDisplay_0 (this)))
(cl-defmethod jm_getDisplay_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Display.jm_getDisplay_1 this)))))

    
(unless (fboundp 'jm_getCurrentDisplayable_0) (cl-defgeneric jm_getCurrentDisplayable_0 (this)))
(cl-defmethod jm_getCurrentDisplayable_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCurrent_0 (Display.jm_getDisplay_1 this))))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this AllBinaryMidlet) l_destroyed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_midletDestroyed) l_destroyed))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_midletDestroyed)))))

    
(unless (fboundp 'jm_startApp_0) (cl-defgeneric jm_startApp_0 (this)))
(cl-defmethod jm_startApp_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_pauseApp_0) (cl-defgeneric jm_pauseApp_0 (this)))
(cl-defmethod jm_pauseApp_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_destroyAppInRunnable_2) (cl-defgeneric jm_destroyAppInRunnable_2 (this p1 p2)))
(cl-defmethod jm_destroyAppInRunnable_2 ((this AllBinaryMidlet) l_unconditional l_isProgress)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_destroyApp_1) (cl-defgeneric jm_destroyApp_1 (this p1)))
(cl-defmethod jm_destroyApp_1 ((this AllBinaryMidlet) l_unconditional)
  (let (l_METHOD_NAME)
    (cl-block jreturn
        (setf l_METHOD_NAME "AllBinaryMidlet::destroyApp")
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this l_METHOD_NAME)
            (PreLogUtil.jm_put_3 (Memory.jm_getInfo_0) this l_METHOD_NAME)
            (jm_setDestroyed_1 this t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this l_METHOD_NAME l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setStartStateHashtable_1) (cl-defgeneric jm_setStartStateHashtable_1 (this p1)))
(cl-defmethod jm_setStartStateHashtable_1 ((this AllBinaryMidlet) l_hashtable)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))) this "setStartStateHashtable")
        (setf (JR.lexicalField this 'f_hashtable) l_hashtable))))

    
(unless (fboundp 'jm_getStartStateHashtable_0) (cl-defgeneric jm_getStartStateHashtable_0 (this)))
(cl-defmethod jm_getStartStateHashtable_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_hashtable)))) this "getStartStateHashtable")
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this AllBinaryMidlet))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getStateHashtable")
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_commandAction_2) (cl-defgeneric jm_commandAction_2 (this p1 p2)))
(cl-defmethod jm_commandAction_2 ((this AllBinaryMidlet) l_command l_displayable)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AllBinaryMidlet" "MIDlet")
(JR.inheritStatics "AllBinaryMidlet" "CommandListener")


(JR.classPackage "AllBinaryMidlet" "org.allbinary.midlet")

