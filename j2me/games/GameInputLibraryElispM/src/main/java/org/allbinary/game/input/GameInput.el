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
;;;; package org.allbinary.game.input

(defclass GameInput (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameKeyEventList :initform nil)
   (f_removalGameKeyEventList :initform nil)
   (f_isRemoveDuplicateKeyPresses :initform nil)))

    
(defun GameInput.jnew_2 (l_gameKeyEventList l_removalGameKeyEventList)
  (let ((this (make-instance 'GameInput)))
    (GameInput.jinit_2 this l_gameKeyEventList l_removalGameKeyEventList)
    this))

(defun GameInput.jinit_2 (this l_gameKeyEventList l_removalGameKeyEventList)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameKeyEventList) l_gameKeyEventList)
        (setf (JR.lexicalField this 'f_removalGameKeyEventList) l_removalGameKeyEventList)
        (setf (JR.lexicalField this 'f_isRemoveDuplicateKeyPresses) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_REMOVE_DUPLICATE_KEY_PRESSES)))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (if (and (JR.lexicalField this 'f_isRemoveDuplicateKeyPresses) (jm_contains_1 (JR.lexicalField this 'f_gameKeyEventList) l_gameKeyEvent))
            (progn
            (cl-return-from jreturn)))
        (if (not (null l_gameKeyEvent))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_gameKeyEventList) l_gameKeyEvent))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Danger Passed Null GameKeyEvent" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD)))))))

    
(unless (fboundp 'jm_addForRemoval_1) (cl-defgeneric jm_addForRemoval_1 (this p1)))
(cl-defmethod jm_addForRemoval_1 ((this GameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_removalGameKeyEventList) l_gameKeyEvent))))

    
(unless (fboundp 'jm_isForRemoval_1) (cl-defgeneric jm_isForRemoval_1 (this p1)))
(cl-defmethod jm_isForRemoval_1 ((this GameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_removalGameKeyEventList) l_gameKeyEvent)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this GameInput))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_gameKeyEventList)))))

    
(unless (fboundp 'jm_removeNonAIInputGameKeyEvents_0) (cl-defgeneric jm_removeNonAIInputGameKeyEvents_0 (this)))
(cl-defmethod jm_removeNonAIInputGameKeyEvents_0 ((this GameInput))
  (let (l_list l_gameKeyEvent l_index)
    (cl-block jreturn
        (setf l_list (JR.lexicalField this 'f_gameKeyEventList))
        (setf l_gameKeyEvent nil)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_gameKeyEvent (aref (slot-value l_list 'f_objectArray) l_index))
            (if (/= (jm_getSourceId_0 l_gameKeyEvent) 1)
                (progn
                (jm_removeAt_1 l_list l_index))))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameInput))
  (let (l_removeList l_list l_size l_anyType l_index2 l_index)
    (cl-block jreturn
        (setf l_removeList (JR.lexicalField this 'f_removalGameKeyEventList))
        (setf l_list (JR.lexicalField this 'f_gameKeyEventList))
        (setf l_size (jm_size_0 l_removeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref (slot-value l_removeList 'f_objectArray) l_index))
            (progn
                (setf l_index2 (jm_size_0 l_list))
                (cl-block jbreak (while (>= (setf l_index2 (JR.i32 (- l_index2 1))) 0)
                    (cl-block jcontinue
                (if (eq (aref (slot-value l_list 'f_objectArray) l_index2) l_anyType)
                    (progn
                    (jm_removeAt_1 l_list l_index2))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 l_removeList))))

    
(unless (fboundp 'jm_getRemovalGameKeyEventList_0) (cl-defgeneric jm_getRemovalGameKeyEventList_0 (this)))
(cl-defmethod jm_getRemovalGameKeyEventList_0 ((this GameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_removalGameKeyEventList)))))

    
(unless (fboundp 'jm_getGameKeyEventList_0) (cl-defgeneric jm_getGameKeyEventList_0 (this)))
(cl-defmethod jm_getGameKeyEventList_0 ((this GameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKeyEventList)))))


(JR.classPackage "GameInput" "org.allbinary.game.input")

