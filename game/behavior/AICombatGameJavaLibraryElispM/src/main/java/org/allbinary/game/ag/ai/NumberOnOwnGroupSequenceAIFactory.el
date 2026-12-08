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
;;;; package org.allbinary.game.ag.ai

(defclass NumberOnOwnGroupSequenceAIFactory (JObject)
  ((f_logUtil :initform nil)))

(defun NumberOnOwnGroupSequenceAIFactory.jnew_0 ()
  (let ((this (make-instance 'NumberOnOwnGroupSequenceAIFactory)))
    (NumberOnOwnGroupSequenceAIFactory.jinit_0 this)
    this))

(defun NumberOnOwnGroupSequenceAIFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this NumberOnOwnGroupSequenceAIFactory) l_hashtable l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let (l_integerArray l_list l_integerCanBeNull l_index l_stringBuffer l_commonStrings l_numberOnSameTeam)
    (cl-block jreturn
        (setf l_integerArray (slot-value (NumberInSameGroupSequence.jm_getInstance_0) 'f_NUMBER_ON_SAME_TEAM_SEQUENCE))
        (setf l_list (BasicArrayListD.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_integerArray))
                (cl-block jcontinue
            (setf l_integerCanBeNull (jm_get_1 l_hashtable (aref l_integerArray l_index)))
            (if (null l_integerCanBeNull)
                (progn
                (cl-return-from jbreak)))
            (jm_add_1 l_list l_integerCanBeNull))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Total AI Properties: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 l_list))
        (jm_append_1 l_stringBuffer " == Total AI: ")
        (jm_appendint_1 l_stringBuffer (length l_artificialIntelligenceInterface))
        (jm_append_1 l_stringBuffer " + 1")
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (if (> (JR.i32 (- (length l_artificialIntelligenceInterface) 1)) (jm_size_0 l_list))
            (progn
            (JR.throw (JR.newException "Exception" "Not enough AI properties."))))
        (if (< (JR.i32 (- (length l_artificialIntelligenceInterface) 1)) (jm_size_0 l_list))
            (progn
            (JR.throw (JR.newException "Exception" "Too Many AI properties."))))
        (setf l_numberOnSameTeam (JR.newArray nil (jm_size_0 l_list)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_numberOnSameTeam))
                (cl-block jcontinue
            (setf (aref l_numberOnSameTeam l_index) (aref (slot-value l_list 'f_objectArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (NumberOnOwnGroupSequenceAI.jnew_4 l_numberOnSameTeam l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)))))


(JR.classPackage "NumberOnOwnGroupSequenceAIFactory" "org.allbinary.game.ag.ai")

