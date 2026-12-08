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

(defclass NumberInSameGroupSequence (JObject)
  ((f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE :initform nil)
   (f_NUMBER_ON_SAME_TEAM_SEQUENCE :initform nil)))

    
(defun NumberInSameGroupSequence.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NumberInSameGroupSequence.jnew_0)))))

    
(defun NumberInSameGroupSequence.jnew_0 ()
  (let ((this (make-instance 'NumberInSameGroupSequence)))
    (NumberInSameGroupSequence.jinit_0 this)
    this))

(defun NumberInSameGroupSequence.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
  (let (l_smallIntegerSingletonFactory)
    (cl-block jreturn
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO) (jm_getAt_1 l_smallIntegerSingletonFactory 100))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE) (jm_getAt_1 l_smallIntegerSingletonFactory 101))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO) (jm_getAt_1 l_smallIntegerSingletonFactory 102))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE) (jm_getAt_1 l_smallIntegerSingletonFactory 103))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR) (jm_getAt_1 l_smallIntegerSingletonFactory 104))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE) (jm_getAt_1 l_smallIntegerSingletonFactory 105))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX) (jm_getAt_1 l_smallIntegerSingletonFactory 106))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN) (jm_getAt_1 l_smallIntegerSingletonFactory 107))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT) (jm_getAt_1 l_smallIntegerSingletonFactory 108))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE) (jm_getAt_1 l_smallIntegerSingletonFactory 109))
        (setf (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE) (vector (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT) (JR.lexicalField this 'f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE)))))
  this)


(JR.classPackage "NumberInSameGroupSequence" "org.allbinary.game.ag.ai")

