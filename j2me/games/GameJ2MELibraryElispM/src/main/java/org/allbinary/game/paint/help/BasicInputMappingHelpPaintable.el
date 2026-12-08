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
;;;; package org.allbinary.game.paint.help

(defclass BasicInputMappingHelpPaintable (HelpPaintable)
  ((f_gameInputMappingArray :initform nil)
   (f_NONE :initform nil)))

    
(defun BasicInputMappingHelpPaintable.jnew_2 (l_gameInputMappingArray l_basicColor)
  (let ((this (make-instance 'BasicInputMappingHelpPaintable)))
    (BasicInputMappingHelpPaintable.jinit_2 this l_gameInputMappingArray l_basicColor)
    this))

(defun BasicInputMappingHelpPaintable.jinit_2 (this l_gameInputMappingArray l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HelpPaintable" 3 this "Help Screen" (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) l_basicColor)
    
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE)) nil)
        (setf (JR.lexicalField this 'f_gameInputMappingArray) l_gameInputMappingArray)
        (jm_update_2 this (JR.lexicalField this 'f_NONE) (JR.lexicalField this 'f_NONE))))
  this)

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this BasicInputMappingHelpPaintable) l_selectedGameKey l_selectedInput)
  (let (l_gameKeyMapping l_EQUAL l_stringMaker l_size l_keyInfo l_gameInputMapping l_gameKey l_list l_index)
    (cl-block jreturn
        (setf l_gameKeyMapping (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))
        (setf l_EQUAL " = ")
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_size (length (JR.lexicalField this 'f_gameInputMappingArray)))
        (setf l_keyInfo (JR.newArray nil l_size))
        (setf l_gameInputMapping nil)
        (setf l_gameKey nil)
        (setf l_list nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameInputMapping (aref (JR.lexicalField this 'f_gameInputMappingArray) l_index))
            (setf l_gameKey (jm_getGameKey_0 l_gameInputMapping))
            (setf l_list (jm_getMappedInput_1 (jm_getInputMapping_0 l_gameKeyMapping) l_gameKey))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (setf (aref l_keyInfo l_index) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (jm_getName_0 l_gameInputMapping)) l_EQUAL) (jm_get_1 this l_list)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.superCall (quote HelpPaintable) (function jm_setInputInfoP_1) this l_keyInfo))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this BasicInputMappingHelpPaintable) l_keyList)
  (let (l_commonSeps l_stringBuffer l_AND l_key l_size l_index)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_AND "and ")
        (setf l_key nil)
        (setf l_size (jm_size_0 l_keyList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref (slot-value l_keyList 'f_objectArray) l_index))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_key))
            (if (< (JR.i32 (+ l_index 1)) (jm_size_0 l_keyList))
                (progn
                (if (= (jm_size_0 l_keyList) 2)
                    (progn
                    (jm_append_1 (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE)) l_AND))
                    (progn
                    (if (= (JR.i32 (+ l_index 2)) (jm_size_0 l_keyList))
                        (progn
                        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP))
                        (jm_append_1 l_stringBuffer l_AND))
                        (progn
                        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP)))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BasicInputMappingHelpPaintable" "HelpPaintable")


(JR.classPackage "BasicInputMappingHelpPaintable" "org.allbinary.game.paint.help")

