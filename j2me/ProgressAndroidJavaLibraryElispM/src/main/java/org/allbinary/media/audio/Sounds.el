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
;;;; package org.allbinary.media.audio

(defclass Sounds (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_soundStrings :initform nil)
   (f_soundsFactoryInterface :initform nil)))

    
(defun Sounds.jnew_1 (l_soundsFactoryInterface)
  (let ((this (make-instance 'Sounds)))
    (Sounds.jinit_1 this l_soundsFactoryInterface)
    this))

(defun Sounds.jinit_1 (this l_soundsFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_soundStrings) (SoundStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_soundsFactoryInterface) l_soundsFactoryInterface)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this Sounds))
  (let (l_commonLabels l_progressCanvas l_soundInterfaceArray l_smallIntegerSingletonFactory l_indexInteger l_indexString l_stringBuffer l_soundInterfaceCanBeNull l_i)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_init_0 (JR.lexicalField this 'f_soundsFactoryInterface))
        (setf l_soundInterfaceArray (jm_getSoundInterfaceArray_0 (JR.lexicalField this 'f_soundsFactoryInterface)))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_indexInteger nil)
        (setf l_indexString nil)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_soundInterfaceArray))
                (cl-block jcontinue
            (setf l_soundInterfaceCanBeNull (aref l_soundInterfaceArray l_i))
            (if (not (null l_soundInterfaceCanBeNull))
                (progn
                (setf l_indexInteger (jm_getAt_1 l_smallIntegerSingletonFactory l_i))
                (setf l_indexString (jm_toString_0 l_indexInteger))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_INDEX_LABEL))
                (jm_append_1 l_stringBuffer l_indexString)
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_soundStrings) 'f_SOUND))
                (jm_append_1 l_stringBuffer (JR.className l_soundInterfaceCanBeNull))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
                (jm_init_0 l_soundInterfaceCanBeNull)
                (jm_addNormalPortion_2 l_progressCanvas 100 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_soundStrings) 'f_INIT_SOUND)) l_indexString))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (jm_setInitialized_1 (JR.lexicalField this 'f_soundsFactoryInterface) t)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))

    
(unless (fboundp 'jm_stopAll_0) (cl-defgeneric jm_stopAll_0 (this)))
(cl-defmethod jm_stopAll_0 ((this Sounds))
  (let (l_soundInterfaceArray l_progressCanvas l_player l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_soundStrings) 'f_STOP_ALL))
        (setf l_soundInterfaceArray (jm_getSoundInterfaceArray_0 (JR.lexicalField this 'f_soundsFactoryInterface)))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (setf l_player nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_soundInterfaceArray))
                (cl-block jcontinue
            (if (not (null (aref l_soundInterfaceArray l_index)))
                (progn
                (setf l_player (jm_getPlayerP_0 (aref l_soundInterfaceArray l_index)))
                (if (not (null l_player))
                    (progn
                    (jm_stop_0 l_player)
                    (jm_addPortion_3 l_progressCanvas 100 (slot-value (JR.lexicalField this 'f_soundStrings) 'f_STOPPING_SOUND) l_index))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_closeAll_0) (cl-defgeneric jm_closeAll_0 (this)))
(cl-defmethod jm_closeAll_0 ((this Sounds))
  (let (l_soundInterfaceArray l_progressCanvas l_player l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_soundStrings) 'f_CLOSE_ALL))
        (setf l_soundInterfaceArray (jm_getSoundInterfaceArray_0 (JR.lexicalField this 'f_soundsFactoryInterface)))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (setf l_player nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_soundInterfaceArray))
                (cl-block jcontinue
            (if (not (null (aref l_soundInterfaceArray l_index)))
                (progn
                (setf l_player (jm_getPlayerP_0 (aref l_soundInterfaceArray l_index)))
                (if (not (null l_player))
                    (progn
                    (jm_close_0 l_player)
                    (jm_addPortion_3 l_progressCanvas 100 (slot-value (JR.lexicalField this 'f_soundStrings) 'f_CLOSING_SOUND) l_index))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "Sounds" "org.allbinary.media.audio")

